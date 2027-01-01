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

Describe 'Add-TfcIPAllowListRange' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = @{ id = 'ial-test'; type = 'cidr-range-lists' } }
        }
    }

    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Add-TfcIPAllowListRange | Should -Not -BeNullOrEmpty
        }
    }

    Context 'API Interaction' {
        It 'Should send one request for each range' {
            Add-TfcIPAllowListRange -IPAllowListId 'crl-1' -CidrRange '10.0.0.0/8', '192.168.1.0/24' -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 2 -Exactly
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $attributes = ($Body | ConvertFrom-Json).data.attributes
                $Uri -eq '/cidr-range-lists/crl-1/relationships/cidr-ranges' -and $attributes.range -eq '192.168.1.0/24' -and $attributes.enabled
            }
        }
    }
}
