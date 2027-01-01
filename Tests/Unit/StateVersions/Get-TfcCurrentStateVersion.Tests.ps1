BeforeAll {
    # Import helpers and mocks first
    $helpersPath = Join-Path $PSScriptRoot '..' '..' 'Helpers' 'TestHelpers.psm1'
    Import-Module $helpersPath -Force

    $mocksPath = Join-Path $PSScriptRoot '..' '..' 'Mocks' 'TfcMocks.psm1'
    Import-Module $mocksPath -Force

    # Only import module if not already loaded
    $modulePath = Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1'
    if (-not (Get-Module TerraformCloud)) {
        Import-Module $modulePath -Force
    }

    $env:TFE_TOKEN = "test-token-12345"
}

AfterAll {
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
    Remove-Module TestHelpers -Force -ErrorAction SilentlyContinue
    Remove-Module TfcMocks -Force -ErrorAction SilentlyContinue
}

Describe 'Get-TfcCurrentStateVersion' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockStateVersion }
        }
    }

    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcCurrentStateVersion | Should -Not -BeNullOrEmpty
        }
    }

    Context 'API Interaction' {
        It 'Should download the state with the token of the connection' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud {
                return @{ data = @{ attributes = @{ 'hosted-state-download-url' = 'https://archivist.terraform.io/v1/object/abc' } } }
            }
            Mock Invoke-WebRequest -ModuleName TerraformCloud { }

            Get-TfcCurrentStateVersion -WorkspaceId 'ws-abc123def456ghi7' -OutputPath './terraform.tfstate'

            Should -Invoke Invoke-WebRequest -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq 'https://archivist.terraform.io/v1/object/abc' -and $OutFile -eq './terraform.tfstate' -and
                [System.Net.NetworkCredential]::new('', $Token).Password -eq 'test-token-12345'
            }
        }
    }
}
