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

Describe 'Get-TfcOrganizationTag' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = @(@{ id = 'tag-1'; attributes = @{ name = 'production' } }) }
        }
    }

    It 'Should list the tags of the organization' {
        $result = Get-TfcOrganizationTag -OrganizationName 'my-org'

        $result.data[0].id | Should -Be 'tag-1'
        Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
            $Uri -eq '/organizations/my-org/tags' -and -not $AllPages
        }
    }

    It 'Should read every page with -AllPages' {
        Get-TfcOrganizationTag -OrganizationName 'my-org' -AllPages

        Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { [bool]$AllPages }
    }

    It 'Should not offer one tag by its ID, which the API cannot return' {
        (Get-Command Get-TfcOrganizationTag).Parameters.Keys | Should -Not -Contain 'TagId'
    }
}
