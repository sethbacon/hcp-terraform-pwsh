<#
.SYNOPSIS
    Takes the site auditor role from a user
.DESCRIPTION
    Ends the access of a site auditor to all organizations of Terraform Enterprise. Only for site administrators of Terraform Enterprise.
.PARAMETER UserId
    The ID of the user (format: user-xxxxx)
.EXAMPLE
    Revoke-TfcSiteAuditor -UserId "user-abc123"
#>
function Revoke-TfcSiteAuditor {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UserId
    )

    if ($PSCmdlet.ShouldProcess("User: $UserId", "Take the site auditor role away")) {
        return Invoke-TfcApi -Uri "/admin/users/$UserId/actions/revoke_site_auditor" -Method POST
    }
}
