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

Describe 'Get-TfcStateFile' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockStateVersion }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcStateFile | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        BeforeEach {
            Mock Invoke-TfcApi -ModuleName TerraformCloud { @{ data = @{ attributes = @{ 'hosted-state-download-url' = 'https://app.terraform.io/state' } } } }
            Mock Invoke-WebRequest -ModuleName TerraformCloud {
                if (-not $OutFile) { @{ Content = [System.Text.Encoding]::UTF8.GetBytes('{"version":4,"lineage":"ü"}') } }
            }
        }

        It 'returns the text of the state' {
            Get-TfcStateFile -StateVersionId 'sv-1' | Should -BeExactly '{"version":4,"lineage":"ü"}'
        }

        It 'downloads with the token of the connection, to the file' {
            Get-TfcStateFile -StateVersionId 'sv-1' -OutputPath 'TestDrive:/out.tfstate' | Should -Be 'TestDrive:/out.tfstate'
            Should -Invoke Invoke-WebRequest -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq 'https://app.terraform.io/state' -and $Authentication -eq 'Bearer' -and $OutFile -eq 'TestDrive:/out.tfstate' -and
                [System.Net.NetworkCredential]::new('', $Token).Password -eq 'test-token-12345'
            }
        }
    }
}
