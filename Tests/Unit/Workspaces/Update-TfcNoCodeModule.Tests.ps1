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

Describe 'Update-TfcNoCodeModule' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = @{ id = 'nocode-1'; relationships = @{ 'registry-module' = @{ data = @{ id = 'mod-1'; type = 'registry-modules' } } } } }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Update-TfcNoCodeModule | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should name the registry module, without which the API answers "not found"' {
            Update-TfcNoCodeModule -NoCodeModuleId 'nocode-1' -VersionPin '1.2.0' -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $data = if ($Body) { ($Body | ConvertFrom-Json).data }
                $Uri -eq '/no-code-modules/nocode-1' -and $Method -eq 'PATCH' -and
                $data.relationships.'registry-module'.data.id -eq 'mod-1' -and
                $data.attributes.'version-pin' -eq '1.2.0' -and $data.attributes.PSObject.Properties.Name -notcontains 'enabled'
            }
        }
    }
}
