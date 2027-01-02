<#
.SYNOPSIS
    Gets the run task configurations of a project or an organization
.DESCRIPTION
    Retrieves the configurations that attach run tasks to a project, or the one that attaches a run task to the whole organization.
.PARAMETER Organization
    The name of the organization
.PARAMETER ProjectId
    The ID of the project
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER RunTaskId
    The ID of a run task, to get its configuration for the whole organization
.EXAMPLE
    Get-TfcRunTaskConfig -Organization "my-org" -RunTaskId "task-123"
.EXAMPLE
    Get-TfcRunTaskConfig -Organization "my-org" -ProjectId "prj-123"
#>
function Get-TfcRunTaskConfig {
    [CmdletBinding(DefaultParameterSetName = 'Project')]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [string]$Organization,

        [Parameter(Mandatory = $true, Position = 1, ParameterSetName = 'Project')]
        [string]$ProjectId,

        [Parameter(Mandatory = $false, ParameterSetName = 'Project')]
        [switch]$AllPages,

        [Parameter(Mandatory = $true, ParameterSetName = 'Task')]
        [string]$RunTaskId
    )

    if ($RunTaskId) {
        $query = ConvertTo-FilterQuery ([ordered]@{ 'q[task_id]' = $RunTaskId; 'q[owner_type]' = 'organizations'; 'q[owner_id]' = $Organization })
        return Invoke-TfcApi -Uri "/organizations/$Organization/task-configs/for-owner$query"
    }

    return Invoke-TfcApi -Uri "/organizations/$Organization/task-configs?filter[target_type]=projects&filter[target_id]=$ProjectId" -AllPages:$AllPages
}
