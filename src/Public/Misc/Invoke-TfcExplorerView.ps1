<#
.SYNOPSIS
    Runs a saved view of the explorer
.DESCRIPTION
    Runs the query of a saved view and returns the current rows.
.PARAMETER Organization
    The organization name
.PARAMETER ViewId
    The ID of the saved view (format: sq-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Invoke-TfcExplorerView -Organization "my-org" -ViewId "sq-abc123" -AllPages
#>
function Invoke-TfcExplorerView {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$ViewId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/explorer/views/$ViewId/results" -AllPages:$AllPages
}
