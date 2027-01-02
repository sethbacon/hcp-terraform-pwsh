<#
.SYNOPSIS
    Lists the transfers of workspaces to other organizations
.DESCRIPTION
    Shows the transfers that you have access to, or one of them, with the status and what it waits for. Only in Terraform Enterprise.
.PARAMETER TransferId
    The ID of one transfer (format: wt-xxxxx)
.PARAMETER IncludeEvents
    Also return what happened in a transfer, such as errors, under "included"
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcWorkspaceTransfer -AllPages
.EXAMPLE
    Get-TfcWorkspaceTransfer -TransferId "wt-abc123" -IncludeEvents
#>
function Get-TfcWorkspaceTransfer {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$TransferId,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeEvents,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllPages
    )

    $query = if ($IncludeEvents) { '?include=events' }
    if ($TransferId) { return Invoke-TfcApi -Uri "/workspace-transfers/$TransferId$query" }
    return Invoke-TfcApi -Uri "/workspace-transfers$query" -AllPages:$AllPages
}
