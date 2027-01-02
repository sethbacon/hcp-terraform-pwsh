<#
.SYNOPSIS
    Sends a test text message from Terraform Enterprise
.DESCRIPTION
    Checks the text message settings with a message to a phone number. The number is not saved. Only for site administrators of Terraform Enterprise.
.PARAMETER PhoneNumber
    The phone number that gets the message
.EXAMPLE
    Send-TfcAdminTwilioTest -PhoneNumber "555-555-0100"
#>
function Send-TfcAdminTwilioTest {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PhoneNumber
    )

    $body = @{ data = @{ attributes = @{ 'test-number' = $PhoneNumber } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Phone number: $PhoneNumber", "Send a test message")) {
        Invoke-TfcApi -Uri "/admin/twilio-settings/verify" -Method POST -Body $body | Out-Null
        return $true
    }
}
