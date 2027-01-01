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

Describe 'Invoke-TfcStateRollback' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockStateVersion }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Invoke-TfcStateRollback | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should name the state version to roll back to' {
            Invoke-TfcStateRollback -WorkspaceId 'ws-abcdefghijklmnop' -StateVersionId 'sv-1' -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq '/workspaces/ws-abcdefghijklmnop/state-versions' -and $Method -eq 'PATCH' -and
                ($Body | ConvertFrom-Json).data.relationships.'rollback-state-version'.data.id -eq 'sv-1'
            }
        }
    }
}
