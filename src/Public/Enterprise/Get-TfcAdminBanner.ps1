<#
.SYNOPSIS
    Lists the announcements of Terraform Enterprise
.DESCRIPTION
    Shows the banners of Terraform Enterprise, also those that start later. Only site administrators can do this without -Active.
.PARAMETER Active
    Only what users see now. This does not need a site administrator
.EXAMPLE
    Get-TfcAdminBanner
.EXAMPLE
    Get-TfcAdminBanner -Active
#>
function Get-TfcAdminBanner {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [switch]$Active
    )

    return Invoke-TfcApi -Uri "$(if (-not $Active) { '/admin' })/banners"
}
