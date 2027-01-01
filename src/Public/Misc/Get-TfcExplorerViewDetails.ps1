<#
.SYNOPSIS
    Gets one saved view of the explorer
.DESCRIPTION
    Retrieves the name and the query of a saved view. Invoke-TfcExplorerView runs the query.
.PARAMETER Organization
    The organization name
.PARAMETER ViewId
    The ID of the saved view (format: sq-xxxxx)
.EXAMPLE
    Get-TfcExplorerViewDetails -Organization "my-org" -ViewId "sq-abc123"
#>
function Get-TfcExplorerViewDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$ViewId
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/explorer/views/$ViewId"
}
