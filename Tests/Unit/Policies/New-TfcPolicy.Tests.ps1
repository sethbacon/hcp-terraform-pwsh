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

Describe 'New-TfcPolicy' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockPolicy }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command New-TfcPolicy | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should create the policy and upload its code' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud { return @{ data = @{ id = 'pol-123' } } }

            $policy = New-TfcPolicy -OrganizationName 'my-org' -Name 'require-tags' -Kind sentinel -EnforcementLevel advisory -PolicyCode 'main = rule { true }'

            $policy.data.id | Should -Be 'pol-123'
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq '/organizations/my-org/policies' -and $Method -eq 'POST'
            }
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq '/policies/pol-123/upload' -and $Method -eq 'PUT' -and $Body -eq 'main = rule { true }'
            }
        }
    }
}
