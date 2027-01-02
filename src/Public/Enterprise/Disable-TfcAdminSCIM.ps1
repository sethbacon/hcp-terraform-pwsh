<#
.SYNOPSIS
    Turns SCIM off and resets it
.DESCRIPTION
    Ends the work of the identity provider for the whole server. It also removes the groups of the site administrators and the site
    auditors from the settings. To stop it only for a while, use Update-TfcAdminSCIMSettings -Paused $true.
    Only for site administrators of Terraform Enterprise.
.EXAMPLE
    Disable-TfcAdminSCIM
#>
function Disable-TfcAdminSCIM {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param()

    if ($PSCmdlet.ShouldProcess("Terraform Enterprise", "Turn SCIM off and reset it")) {
        return Invoke-TfcApi -Uri "/admin/scim-settings" -Method DELETE
    }
}
