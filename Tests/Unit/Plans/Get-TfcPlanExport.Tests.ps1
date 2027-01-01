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

Describe 'Get-TfcPlanExport' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockPlan }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcPlanExport | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should download the export when a path is given' {
            Mock Save-TfcPlanExport -ModuleName TerraformCloud { return $true }

            Get-TfcPlanExport -PlanExportId 'pe-123' -OutputPath './export.tar.gz'

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -eq '/plan-exports/pe-123' }
            Should -Invoke Save-TfcPlanExport -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $PlanExportId -eq 'pe-123' -and $OutputPath -eq './export.tar.gz'
            }
        }

        It 'Should not download anything without a path' {
            Mock Save-TfcPlanExport -ModuleName TerraformCloud { return $true }

            Get-TfcPlanExport -PlanExportId 'pe-123'

            Should -Invoke Save-TfcPlanExport -ModuleName TerraformCloud -Times 0
        }
    }
}
