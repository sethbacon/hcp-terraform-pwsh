<#
.SYNOPSIS
    Lists the workspaces that use a run task
.DESCRIPTION
    Retrieves the connections between a run task and workspaces, with the stages and the enforcement level of each.
.PARAMETER RunTaskId
    The ID of the run task (format: task-xxxxx)
.PARAMETER Include
    Also return these related objects, under "included"
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRunTaskWorkspace -RunTaskId "task-123" -Include workspace
#>
function Get-TfcRunTaskWorkspace {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$RunTaskId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('workspace')]
        [string[]]$Include,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/tasks/$RunTaskId/relationships/workspace-tasks$(ConvertTo-FilterQuery @{ include = $Include })" -AllPages:$AllPages
}
