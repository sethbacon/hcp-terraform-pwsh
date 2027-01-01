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

Describe 'Get-TfcUserToken' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcUserToken | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'asks for the tokens by the ID of the current user, because the API does not know "current"' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith { @{ data = @{ id = 'user-1' } } }
            Get-TfcUserToken
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -ceq '/users/user-1/authentication-tokens' }
        }
    }
}
