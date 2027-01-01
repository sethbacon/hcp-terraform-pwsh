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

Describe 'Set-TfcWorkspaceVariable' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspaceVariable }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Set-TfcWorkspaceVariable | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        BeforeEach {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -ParameterFilter { $Uri -clike '*/vars' -and $Method -ne 'POST' } -MockWith {
                @{ data = @(@{ id = 'var-1'; attributes = @{ key = 'region'; category = 'env' } }) }
            }
        }

        It 'creates a variable that does not exist' {
            Set-TfcWorkspaceVariable -WorkspaceId 'ws-abcdefghijklmnop' -Key 'size' -Value '1' -Category env
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Method -eq 'POST' -and $Uri -ceq '/workspaces/ws-abcdefghijklmnop/vars' }
        }

        It 'updates a variable that exists' {
            Set-TfcWorkspaceVariable -WorkspaceId 'ws-abcdefghijklmnop' -Key 'region' -Value 'eu' -Category env
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Method -eq 'PATCH' -and $Uri -ceq '/workspaces/ws-abcdefghijklmnop/vars/var-1' -and ($Body | ConvertFrom-Json).data.attributes.value -eq 'eu' }
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 0 -ParameterFilter { $Method -eq 'POST' }
        }

        It 'creates a Terraform variable when an environment variable has the same name' {
            Set-TfcWorkspaceVariable -WorkspaceId 'ws-abcdefghijklmnop' -Key 'region' -Value 'eu' -Category terraform
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Method -eq 'POST' }
        }
    }
}
