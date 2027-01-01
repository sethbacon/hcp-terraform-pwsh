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

Describe 'Get-TfcRunTrigger' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockRun }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcRunTrigger | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'asks for the inbound triggers by default, because the API requires a type' {
            Get-TfcRunTrigger -WorkspaceId 'ws-abcdefghijklmnop'
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -ceq '/workspaces/ws-abcdefghijklmnop/run-triggers?filter%5Brun-trigger%5D%5Btype%5D=inbound' }
        }

        It 'asks for the outbound triggers with -Type outbound' {
            Get-TfcRunTrigger -WorkspaceId 'ws-abcdefghijklmnop' -Type outbound -AllPages
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -clike '*=outbound' -and $AllPages }
        }
    }
}
