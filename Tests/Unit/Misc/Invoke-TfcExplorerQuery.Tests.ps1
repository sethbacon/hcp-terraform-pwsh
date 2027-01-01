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

Describe 'Invoke-TfcExplorerQuery' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Invoke-TfcExplorerQuery | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should encode the filters, the sort order and the fields' {
            Invoke-TfcExplorerQuery -Organization 'test-org' -Type 'workspaces' -Sort '-drifted' -Field 'workspace_name', 'drifted' -Filter @(
                @{ Field = 'workspace_name'; Operator = 'contains'; Value = 'a&b' }
                @{ Field = 'drifted'; Operator = 'is'; Value = 'true' }
            )

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                [uri]::UnescapeDataString($Uri) -eq ('/organizations/test-org/explorer?type=workspaces&sort=-drifted&fields=workspace_name,drifted' +
                    '&filter[0][workspace_name][contains][0]=a&b&filter[1][drifted][is][0]=true') -and $Uri -like '*=a%26b&*'
            }
        }
    }
}
