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

Describe 'Set-TfcWorkspaceSSHKey' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Set-TfcWorkspaceSSHKey | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should send the ID of the key, or null to unassign it' -ForEach @(
            @{ arguments = @{ SSHKeyId = 'sshkey-1' }; id = 'sshkey-1' }
            @{ arguments = @{}; id = $null }
        ) {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith { return @{ data = @{ id = 'ws-1' } } }

            Set-TfcWorkspaceSSHKey -Organization 'test-org' -WorkspaceName 'web' @arguments -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                if ($Uri -ne '/workspaces/ws-1/relationships/ssh-key') { return $false }
                $attributes = ($Body | ConvertFrom-Json -AsHashtable).data.attributes
                $attributes.ContainsKey('id') -and $attributes.id -eq $id
            }
        }
    }
}
