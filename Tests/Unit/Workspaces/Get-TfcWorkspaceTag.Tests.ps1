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

Describe 'Get-TfcWorkspaceTag' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcWorkspaceTag | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should read the tags of the workspace' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
                if ($Uri -like '/organizations/*') { return @{ data = @{ id = 'ws-abc123' } } }
                return @{ data = @(@{ id = 'tag-1' }, @{ id = 'tag-2' }) }
            }

            (Get-TfcWorkspaceTag -Organization 'test-org' -Workspace 'test-workspace').id | Should -Be @('tag-1', 'tag-2')

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -eq '/workspaces/ws-abc123/relationships/tags' }
        }

        It 'Should read the tags of a workspace by its ID' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith { return @{ data = @(@{ id = 'tag-1' }) } }

            (Get-TfcWorkspaceTag -WorkspaceId 'ws-9').id | Should -Be 'tag-1'

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -eq '/workspaces/ws-9/relationships/tags' }
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly
        }
    }
}
