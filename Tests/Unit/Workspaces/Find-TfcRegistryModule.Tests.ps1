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

Describe 'Find-TfcRegistryModule' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Find-TfcRegistryModule | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'searches in the registry of the organization' {
            Find-TfcRegistryModule -OrganizationName 'my-org' -Query 'v pc' -Provider 'aws'
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -clike '/organizations/my-org/registry-modules`?q=v%20pc&*' -and $Uri -clike '*&filter%5Bprovider%5D=aws' }
        }

        It 'needs an organization, because the API has no search without one' {
            (Get-Command Find-TfcRegistryModule).Parameters['OrganizationName'].Attributes.Mandatory | Should -BeTrue
        }
    }
}
