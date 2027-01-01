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

Describe 'Add-TfcProjectTeamAccess' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockOrganization }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Add-TfcProjectTeamAccess | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should send the custom permissions in workspace-access' {
            Add-TfcProjectTeamAccess -ProjectId 'prj-1' -TeamId 'team-1' -Access 'custom' -RunsAccess 'plan' -WorkspaceLockingAccess $false -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $attributes = ($Body | ConvertFrom-Json).data.attributes
                $attributes.access -eq 'custom' -and $attributes.'workspace-access'.runs -eq 'plan' -and $attributes.'workspace-access'.locking -eq $false
            }
        }
    }
}
