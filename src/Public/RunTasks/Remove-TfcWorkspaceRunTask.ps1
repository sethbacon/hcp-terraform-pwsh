<#
.SYNOPSIS
    Removes a run task from a workspace
.DESCRIPTION
    Detaches a run task from a workspace
.PARAMETER WorkspaceId
    The ID of the workspace that the task is attached to
.PARAMETER WorkspaceTaskId
    The workspace task ID to remove
.EXAMPLE
    Remove-TfcWorkspaceRunTask -WorkspaceId "ws-123" -WorkspaceTaskId "wstask-abc123"
.OUTPUTS
    None
#>
function Remove-TfcWorkspaceRunTask {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [string]$WorkspaceTaskId
    )

    if ($PSCmdlet.ShouldProcess("Workspace Task $WorkspaceTaskId", "Remove")) {
        Write-Verbose "Removing workspace task: $WorkspaceTaskId"
        Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/tasks/$WorkspaceTaskId" -Method DELETE | Out-Null
        return $true
    }
}
