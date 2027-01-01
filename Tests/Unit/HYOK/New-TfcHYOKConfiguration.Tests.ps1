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

Describe 'New-TfcHYOKConfiguration' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud
    }

    Context 'Parameter Validation' {
        It 'Should have Organization parameter as mandatory' {
            $command = Get-Command New-TfcHYOKConfiguration
            $command.Parameters['Organization'].Attributes.Mandatory | Should -Be $true
        }

        It 'Should have Name parameter as mandatory' {
            $command = Get-Command New-TfcHYOKConfiguration
            $command.Parameters['Name'].Attributes.Mandatory | Should -Be $true
        }
    }

    Context 'API Interaction' {
        It 'Should call correct API endpoint with POST' {
            New-TfcHYOKConfiguration -Organization 'test-org' -Name 'test-config' -KekId 'my-key' -AgentPoolId 'apool-123' -OidcConfigurationId 'voidc-123' -OidcConfigurationType 'vault' -Confirm:$false
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -ParameterFilter {
                $data = ($Body | ConvertFrom-Json).data
                $Uri -eq '/organizations/test-org/hyok-configurations' -and $Method -eq 'POST' -and
                $data.attributes.'kek-id' -eq 'my-key' -and
                $data.relationships.'agent-pool'.data.id -eq 'apool-123' -and
                $data.relationships.'oidc-configuration'.data.type -eq 'vault-oidc-configurations'
            }
        }
    }

    Context 'ShouldProcess' {
        It 'Should not call API when WhatIf is specified' {
            New-TfcHYOKConfiguration -Organization 'test-org' -Name 'test-config' -KekId 'my-key' -AgentPoolId 'apool-123' -OidcConfigurationId 'voidc-123' -OidcConfigurationType 'vault' -WhatIf
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 0
        }
    }

    Context 'Verbose Output' {
        It 'Should write verbose message' {
            $verboseOutput = New-TfcHYOKConfiguration -Organization 'test-org' -Name 'test-config' -KekId 'my-key' -AgentPoolId 'apool-123' -OidcConfigurationId 'voidc-123' -OidcConfigurationType 'vault' -Confirm:$false -Verbose 4>&1
            $verboseOutput | Should -Not -BeNullOrEmpty
        }
    }
}
