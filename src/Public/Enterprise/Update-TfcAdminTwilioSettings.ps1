<#
.SYNOPSIS
    Changes the text message settings of Terraform Enterprise
.DESCRIPTION
    Sets with which Twilio account Terraform Enterprise sends text messages for two-factor authentication. Settings that are not given stay as they are.
    Only for site administrators of Terraform Enterprise.
.PARAMETER Enabled
    Whether Terraform Enterprise sends text messages
.PARAMETER AccountSid
    The ID of the Twilio account
.PARAMETER AuthToken
    The token of the Twilio account
.PARAMETER FromNumber
    The phone number that sends the messages
.EXAMPLE
    Update-TfcAdminTwilioSettings -Enabled $true -AccountSid "AC123" -AuthToken (Read-Host -AsSecureString) -FromNumber "555-555-0100"
#>
function Update-TfcAdminTwilioSettings {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $false)]
        [bool]$Enabled,

        [Parameter(Mandatory = $false)]
        [string]$AccountSid,

        [Parameter(Mandatory = $false)]
        [securestring]$AuthToken,

        [Parameter(Mandatory = $false)]
        [string]$FromNumber
    )

    $body = ConvertTo-AdminSettingBody -Parameters $PSBoundParameters -Type 'twilio-settings'

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Change the text message settings')) {
        return Invoke-TfcApi -Uri '/admin/twilio-settings' -Method PATCH -Body $body
    }
}
