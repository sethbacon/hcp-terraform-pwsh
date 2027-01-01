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

Describe 'Get-TfcProject' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcProject | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should return the project with exactly this name' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
                return @{ data = @(
                        [pscustomobject]@{ id = 'prj-1'; attributes = @{ name = 'web frontend' } }
                        [pscustomobject]@{ id = 'prj-2'; attributes = @{ name = 'web' } }
                    )
                }
            }

            (Get-TfcProject -Organization 'test-org' -Name 'web').data.id | Should -Be 'prj-2'

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -eq '/organizations/test-org/projects?filter%5Bnames%5D=web' }
        }

        It 'Should fail for a name that does not exist' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith { return @{ data = @() } }

            { Get-TfcProject -Organization 'test-org' -Name 'web' } | Should -Throw "*'web' not found*"
        }
    }
}
