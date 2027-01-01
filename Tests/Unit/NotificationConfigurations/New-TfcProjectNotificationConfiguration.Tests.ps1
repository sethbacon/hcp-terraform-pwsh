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

Describe 'New-TfcProjectNotificationConfiguration' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            return @{ data = @{ id = 'nc-test'; type = 'notification-configurations' } }
        }
    }

    Context 'Function Exists' {
        It 'Should be available' {
            Get-Command New-TfcProjectNotificationConfiguration | Should -Not -BeNullOrEmpty
        }
    }

    Context 'API Interaction' {
        It 'Should send the users as a relationship' {
            New-TfcProjectNotificationConfiguration -ProjectId 'prj-1' -Name 'mail' -DestinationType 'email' -EmailUserIds 'user-1' -Confirm:$false

            Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
                $data = ($Body | ConvertFrom-Json -NoEnumerate).data
                $data.relationships.users.data -is [array] -and $data.relationships.users.data[0].id -eq 'user-1' -and
                $data.attributes.PSObject.Properties.Name -notcontains 'email-user-ids'
            }
        }
    }
}
