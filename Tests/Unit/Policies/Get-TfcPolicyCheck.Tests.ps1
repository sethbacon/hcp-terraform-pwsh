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

Describe 'Get-TfcPolicyCheck' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockPolicy }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcPolicyCheck | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'returns data for an answer that PowerShell leaves as text, because a name in it is empty' {
            Mock Invoke-RestMethod -ModuleName TerraformCloud {
                '{"data":[{"id":"polchk-1","attributes":{"status":"soft_failed","result":{"sentinel":{"data":{"":{"policies":[]}}}}}}]}'
            }
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith (& (Get-Module TerraformCloud) { ${function:Invoke-TfcApi} })
            $check = (Get-TfcPolicyCheck -RunId 'run-1').data[0]
            $check.id | Should -Be 'polchk-1'
            $check.attributes.status | Should -Be 'soft_failed'
        }
    }
}
