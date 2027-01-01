<#
.SYNOPSIS
    Lists the workspaces that may read the state of a workspace
.DESCRIPTION
    Retrieves the remote state consumers of a workspace. A workspace that shares its state with the whole organization
    has every other workspace as a consumer.
.PARAMETER WorkspaceId
    The ID of the workspace
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRemoteStateConsumer -WorkspaceId "ws-123"
#>
function Get-TfcRemoteStateConsumer {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/relationships/remote-state-consumers" -AllPages:$AllPages
}
