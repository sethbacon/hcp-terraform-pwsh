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

Describe 'Get-TfcAuditTrail' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = Get-MockWorkspace }
        }
    }
    
    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command Get-TfcAuditTrail | Should -Not -BeNullOrEmpty
        }
    }
    
    Context 'API Interaction' {
        It 'Should send the start date in UTC' {
            $since = [datetimeoffset]::new(2027, 1, 1, 2, 0, 0, [timespan]::FromHours(2)).LocalDateTime

            Get-TfcAuditTrail -Since $since

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $Uri -eq '/organization/audit-trail?page%5Bnumber%5D=1&since=2027-01-01T00%3A00%3A00.000Z'
            }
        }

        It 'Should follow the page numbers with -AllPages' {
            Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
                if ($Uri -like '*=1') { return @{ data = @('event-1', 'event-2'); pagination = @{ next_page = 2 } } }
                return @{ data = @('event-3'); pagination = @{ next_page = $null } }
            }

            (Get-TfcAuditTrail -AllPages).data | Should -Be @('event-1', 'event-2', 'event-3')
        }
    }
}
