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

Describe 'New-TfcChangeRequest' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command New-TfcChangeRequest | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should create the change request with a bulk action' {
            New-TfcChangeRequest -Organization 'test-org' -WorkspaceId 'ws-1' -Subject 'Pin' -Message 'Please' -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $attributes = ($Body | ConvertFrom-Json -NoEnumerate).data.attributes
                $Uri -eq '/organizations/test-org/explorer/bulk-actions' -and $Method -eq 'POST' -and
                $attributes.action_type -eq 'change_requests' -and $attributes.action_inputs.subject -eq 'Pin' -and
                $attributes.target_ids -is [array] -and $attributes.target_ids[0] -eq 'ws-1'
            }
        }
    }
}
