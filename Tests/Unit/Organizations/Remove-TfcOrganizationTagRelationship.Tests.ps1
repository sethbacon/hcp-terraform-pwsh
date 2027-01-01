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

Describe 'Remove-TfcOrganizationTagRelationship' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockOrganization }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Remove-TfcOrganizationTagRelationship | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'removes the tag from each workspace' {
            Remove-TfcOrganizationTagRelationship -TagId 'tag-1' -WorkspaceIds 'ws-1', 'ws-2' -Confirm:$false
            foreach ($id in 'ws-1', 'ws-2') {
                Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                    $Method -eq 'DELETE' -and $Uri -ceq "/workspaces/$id/relationships/tags" -and ($Body | ConvertFrom-Json).data[0].id -eq 'tag-1'
                }
            }
        }
    }
}
