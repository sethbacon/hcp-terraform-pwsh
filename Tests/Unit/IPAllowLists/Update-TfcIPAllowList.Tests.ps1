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

Describe 'Update-TfcIPAllowList' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = @{ id = 'ial-test'; type = 'cidr-range-lists' } }
        }
    }

    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Update-TfcIPAllowList | Should -Not -BeNullOrEmpty
        }
    }

    Context 'API Interaction' {
        It 'sends the scope that the list has, because the API refuses an update without one' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -ParameterFilter { $Method -eq 'GET' } -MockWith {
                @{ data = @{ attributes = @{ 'enforcement-scope' = 'all_agent_pools' } } }
            }
            Update-TfcIPAllowList -IPAllowListId 'crl-1' -Name 'new' -Confirm:$false
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Method -eq 'PATCH' -and
                ($Body | ConvertFrom-Json).data.attributes.name -eq 'new' -and
                ($Body | ConvertFrom-Json).data.attributes.'enforcement-scope' -eq 'all_agent_pools'
            }
        }

        It 'sends a new scope without asking for the old one' {
            Update-TfcIPAllowList -IPAllowListId 'crl-1' -EnforcementScope organization -Confirm:$false
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Method -eq 'PATCH' -and ($Body | ConvertFrom-Json).data.attributes.'enforcement-scope' -eq 'organization' }
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 0 -ParameterFilter { $Method -eq 'GET' }
        }
    }
}
