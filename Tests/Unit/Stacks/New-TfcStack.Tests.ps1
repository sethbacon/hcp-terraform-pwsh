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

Describe 'New-TfcStack' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command New-TfcStack | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should create the stack in the default project without -ProjectId' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
                return @{ data = @{ relationships = @{ 'default-project' = @{ data = @{ id = 'prj-default' } } } } }
            }

            New-TfcStack -OrganizationName 'test-org' -Name 'web' -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq '/stacks' -and $Method -eq 'POST' -and
                ($Body | ConvertFrom-Json).data.relationships.project.data.id -eq 'prj-default'
            }
        }

        It 'Should create the stack in the given project' {
            New-TfcStack -OrganizationName 'test-org' -Name 'web' -ProjectId 'prj-1' -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq '/stacks' -and ($Body | ConvertFrom-Json).data.relationships.project.data.id -eq 'prj-1'
            }
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 0 -ParameterFilter { $Uri -eq '/organizations/test-org' }
        }
    }
}
