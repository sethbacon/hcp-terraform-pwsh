BeforeAll {
    $modulePath = Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1'
    Import-Module $modulePath -Force

    $env:TFE_TOKEN = "test-token-12345"

    # The error that PowerShell gives for an answer with this status and this text
    function New-HttpError {
        param([int]$Status, [string]$Body)

        $response = [System.Net.Http.HttpResponseMessage]::new($Status)
        $message = "Response status code does not indicate success: $Status ($($response.ReasonPhrase))."
        $exception = [Microsoft.PowerShell.Commands.HttpResponseException]::new($message, $response)
        $record = [System.Management.Automation.ErrorRecord]::new($exception, 'WebCmdletWebResponseException', 'InvalidOperation', $null)
        if ($Body) { $record.ErrorDetails = [System.Management.Automation.ErrorDetails]::new($Body) }
        $record
    }

    function Get-Message {
        param([int]$Status, [string]$Body, [scriptblock]$Command = { Get-TfcOrganization })

        $script:httpError = New-HttpError -Status $Status -Body $Body
        Mock Invoke-RestMethod -ModuleName TerraformCloud -MockWith { throw $script:httpError }
        Mock Invoke-WebRequest -ModuleName TerraformCloud -MockWith { throw $script:httpError }
        try { & $Command } catch { return $_.Exception.Message }
    }
}

AfterAll {
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'The reason of a failed request' {
    It 'Should show the detail of every error once, after the status' {
        $body = '{"errors":[{"status":"422","title":"invalid attribute","detail":"Name can''t be blank","source":{"pointer":"/data/attributes/name"}},{"title":"invalid attribute","detail":"Name can''t be blank"},{"title":"x","detail":"Agent pool not found."}]}'

        Get-Message -Status 422 -Body $body |
            Should -BeExactly "API call failed: Response status code does not indicate success: 422 (Unprocessable Entity). Name can't be blank; Agent pool not found (HTTP UnprocessableEntity)"
    }

    It 'Should show the title of an error without a detail' {
        Get-Message -Status 400 -Body '{"errors":[{"status":"400","title":"invalid document"}]}' |
            Should -BeExactly 'API call failed: Response status code does not indicate success: 400 (Bad Request). invalid document (HTTP BadRequest)'
    }

    It 'Should show an error that is only a text' {
        Get-Message -Status 400 -Body '{"errors":["Invalid provider"]}' | Should -BeLike '*(Bad Request). Invalid provider (HTTP BadRequest)'
    }

    It 'Should show the detail of an answer for identity providers, which has no list of errors' {
        Get-Message -Status 403 -Body '{"schemas":["urn:ietf:params:scim:api:messages:2.0:Error"],"detail":"SCIM is disabled","status":"403"}' |
            Should -BeLike '*(Forbidden). SCIM is disabled (HTTP Forbidden)'
    }

    It 'Should not repeat the status' {
        Get-Message -Status 404 -Body '{"errors":[{"status":"404","title":"not found"}]}' |
            Should -BeExactly 'API call failed: Response status code does not indicate success: 404 (Not Found). (HTTP NotFound)'
    }

    It 'Should show only the status when the answer has no reason: <body>' -ForEach @(
        @{ body = '' }, @{ body = 'upstream connect error' }, @{ body = '{"message":"x"}' }, @{ body = '{"errors":[]}' }, @{ body = '{"errors":[null,{}]}' }, @{ body = 'null' }
    ) {
        Get-Message -Status 502 -Body $body |
            Should -BeExactly 'API call failed: Response status code does not indicate success: 502 (Bad Gateway). (HTTP BadGateway)'
    }

    It 'Should show the reason for a list of all pages' {
        Get-Message -Status 403 -Body '{"errors":[{"detail":"namespace not authorized"}]}' -Command { Get-TfcOrganization -AllPages } |
            Should -BeLike '*(Forbidden). namespace not authorized (HTTP Forbidden)'
    }

    It 'Should show the reason of a download: <name>' -ForEach @(
        @{ name = 'Save-TfcConfigurationVersion'; command = { Save-TfcConfigurationVersion -ConfigurationVersionId 'cv-1' -OutputPath 'TestDrive:/x' -ErrorAction Stop } }
        @{ name = 'Save-TfcPlanExport'; command = { Save-TfcPlanExport -PlanExportId 'pe-1' -OutputPath 'TestDrive:/x' -ErrorAction Stop } }
    ) {
        Get-Message -Status 422 -Body '{"errors":[{"title":"x","detail":"The export has expired"}]}' -Command $command |
            Should -BeLike 'Failed to download *: 422 (Unprocessable Entity). The export has expired'
    }

    It 'Should keep an error that is not an answer of the service' {
        Mock Invoke-RestMethod -ModuleName TerraformCloud -MockWith { throw 'No such host is known.' }

        { Get-TfcOrganization } | Should -Throw -ExpectedMessage 'API call failed: No such host is known.'
    }
}
