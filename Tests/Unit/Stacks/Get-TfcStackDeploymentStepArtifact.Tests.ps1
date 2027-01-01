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

Describe 'Get-TfcStackDeploymentStepArtifact' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = @{ id = 'stack-test' } }
        }
    }

    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcStackDeploymentStepArtifact | Should -Not -BeNullOrEmpty
        }
    }

    Context 'API Interaction' {
        It 'asks for the artifact by its name' {
            Get-TfcStackDeploymentStepArtifact -StackDeploymentStepId 'sds-1' -Name apply-description
            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -ceq '/stack-deployment-steps/sds-1/artifacts?name=apply-description' }
        }
    }
}
