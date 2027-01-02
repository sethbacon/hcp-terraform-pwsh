<#
.SYNOPSIS
    Changes the email settings of Terraform Enterprise
.DESCRIPTION
    Sets with which server Terraform Enterprise sends emails. Settings that are not given stay as they are.
    Only for site administrators of Terraform Enterprise.
.PARAMETER Enabled
    Whether Terraform Enterprise sends emails
.PARAMETER Server
    The address of the mail server
.PARAMETER Port
    The port of the mail server
.PARAMETER Sender
    The email address of the sender
.PARAMETER Auth
    How to sign in to the mail server: none, plain or login
.PARAMETER Username
    The user name for the mail server
.PARAMETER Password
    The password for the mail server
.PARAMETER TestEmailAddress
    Send a test message to this address. The address is not saved
.EXAMPLE
    Update-TfcAdminSMTPSettings -Enabled $true -Server "mail.example.com" -Port 587 -Sender "terraform@example.com" -Auth login -Username "terraform" -Password (Read-Host -AsSecureString)
#>
function Update-TfcAdminSMTPSettings {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $false)]
        [bool]$Enabled,

        [Parameter(Mandatory = $false)]
        [string]$Server,

        [Parameter(Mandatory = $false)]
        [int]$Port,

        [Parameter(Mandatory = $false)]
        [string]$Sender,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'plain', 'login')]
        [string]$Auth,

        [Parameter(Mandatory = $false)]
        [string]$Username,

        [Parameter(Mandatory = $false)]
        [securestring]$Password,

        [Parameter(Mandatory = $false)]
        [string]$TestEmailAddress
    )

    $body = ConvertTo-AdminSettingBody -Parameters $PSBoundParameters -Type 'smtp-settings' -Rename @{ Server = 'host' }

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Change the email settings')) {
        return Invoke-TfcApi -Uri '/admin/smtp-settings' -Method PATCH -Body $body
    }
}
