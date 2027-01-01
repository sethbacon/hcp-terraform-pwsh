BeforeAll {
    $helpersPath = Join-Path $PSScriptRoot '..' '..' 'Helpers' 'TestHelpers.psm1'
    Import-Module $helpersPath -Force
    
    $mocksPath = Join-Path $PSScriptRoot '..' '..' 'Mocks' 'TfcMocks.psm1'
    Import-Module $mocksPath -Force
    
    $modulePath = Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1'
    Import-Module $modulePath -Force
    
    $env:TFE_TOKEN = "test-token-12345"
}

AfterAll {
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
    Remove-Module TestHelpers -Force -ErrorAction SilentlyContinue
    Remove-Module TfcMocks -Force -ErrorAction SilentlyContinue
}

Describe 'Set-TfcWorkspaceTag' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Set-TfcWorkspaceTag | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        BeforeEach {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
                if ($Uri -like '/organizations/*') { return @{ data = @{ id = 'ws-abc123' } } }
                return @{ data = @(
                        @{ id = 'tag-old'; attributes = @{ name = 'old' } }
                        @{ id = 'tag-new'; attributes = @{ name = 'new' } }
                    )
                }
            }
        }

        It 'Should add the tags by name' {
            Set-TfcWorkspaceTag -Organization 'test-org' -Workspace 'test-workspace' -Tags 'new' | Should -Be $true

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq '/workspaces/ws-abc123/relationships/tags' -and $Method -eq 'POST' -and
                ($Body | ConvertFrom-Json).data[0].attributes.name -eq 'new'
            }
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 0 -ParameterFilter { $Method -eq 'DELETE' }
        }

        It 'Should remove only the other tags with -Replace' {
            Set-TfcWorkspaceTag -Organization 'test-org' -Workspace 'test-workspace' -Tags 'new' -Replace | Should -Be $true

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq '/workspaces/ws-abc123/relationships/tags' -and $Method -eq 'DELETE' -and
                (($Body | ConvertFrom-Json).data.id -join ',') -eq 'tag-old'
            }
        }
    }
}
