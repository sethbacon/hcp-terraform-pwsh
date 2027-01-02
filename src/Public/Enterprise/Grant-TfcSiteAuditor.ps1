<#
.SYNOPSIS
    Makes a user a site auditor
.DESCRIPTION
    Lets a user see everything in all organizations of Terraform Enterprise without changing it. Only for site administrators of Terraform Enterprise.
.PARAMETER UserId
    The ID of the user (format: user-xxxxx)
.EXAMPLE
    Grant-TfcSiteAuditor -UserId "user-abc123"
#>
function Grant-TfcSiteAuditor {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UserId
    )

    if ($PSCmdlet.ShouldProcess("User: $UserId", "Make a site auditor")) {
        return Invoke-TfcApi -Uri "/admin/users/$UserId/actions/grant_site_auditor" -Method POST
    }
}
