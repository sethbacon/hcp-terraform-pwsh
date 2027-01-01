<#
.SYNOPSIS
    Lists the saved views of the explorer
.DESCRIPTION
    Retrieves the queries that were saved in the explorer of an organization.
.PARAMETER Organization
    The organization name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcExplorerView -Organization "my-org"
#>
function Get-TfcExplorerView {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/explorer/views" -AllPages:$AllPages
}
