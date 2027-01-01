<#
.SYNOPSIS
    Gets details of a run task
.DESCRIPTION
    Retrieves details of a specific run task by ID
.PARAMETER TaskId
    The run task ID
.PARAMETER Include
    Related objects to add to the answer, under included
.EXAMPLE
    Get-TfcRunTaskDetails -TaskId "task-abc123"
.OUTPUTS
    PSCustomObject representing the run task details
#>
function Get-TfcRunTaskDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TaskId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('workspace_tasks', 'workspace_tasks.workspace')]
        [string[]]$Include
    )

    Write-Verbose "Getting run task details: $TaskId"
    return Invoke-TfcApi -Uri "/tasks/$TaskId$(ConvertTo-FilterQuery @{ include = $Include })"
}
