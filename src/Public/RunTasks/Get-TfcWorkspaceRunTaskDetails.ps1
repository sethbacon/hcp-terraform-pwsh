<#
.SYNOPSIS
    Gets one run task of a workspace
.DESCRIPTION
    Retrieves how a run task is attached to a workspace: its stages and its enforcement level.
.PARAMETER WorkspaceId
    The ID of the workspace
.PARAMETER WorkspaceTaskId
    The ID of the workspace task (format: wstask-xxxxx)
.EXAMPLE
    Get-TfcWorkspaceRunTaskDetails -WorkspaceId "ws-123" -WorkspaceTaskId "wstask-456"
#>
function Get-TfcWorkspaceRunTaskDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [string]$WorkspaceTaskId
    )

    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/tasks/$WorkspaceTaskId"
}
