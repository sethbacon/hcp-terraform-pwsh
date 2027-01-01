<#
.SYNOPSIS
    Gets one task stage
.DESCRIPTION
    Retrieves a stage of a run in which run tasks or policies run, with its status and the IDs of its results.
.PARAMETER TaskStageId
    The ID of the task stage (format: ts-xxxxx)
.EXAMPLE
    Get-TfcRunTaskStageDetails -TaskStageId "ts-123"
#>
function Get-TfcRunTaskStageDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TaskStageId
    )

    return Invoke-TfcApi -Uri "/task-stages/$TaskStageId"
}
