<#
.SYNOPSIS
    Lists the groups of the identity provider
.DESCRIPTION
    Shows the groups that the identity provider has sent to Terraform Enterprise with SCIM. Add-TfcAdminTeamSCIMGroup connects one to a
    team. Only for site administrators of Terraform Enterprise.
.PARAMETER Search
    Only groups with this text in their name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAdminSCIMGroup -Search "platform"
#>
function Get-TfcAdminSCIMGroup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/admin/scim-groups$(ConvertTo-FilterQuery @{ q = $Search })" -AllPages:$AllPages
}
