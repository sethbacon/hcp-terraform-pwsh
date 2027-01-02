<#
.SYNOPSIS
    Gets run task stages
.DESCRIPTION
    Retrieves the run task stages for a run (pre-plan, post-plan, pre-apply, post-apply)
.PARAMETER RunId
    The ID of the run
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRunTaskStage -RunId "run-123"
.OUTPUTS
    Array of PSCustomObjects representing run task stages
#>
function Get-TfcRunTaskStage {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$RunId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Retrieving task stages for run: $RunId"

    $result = Invoke-TfcApi -Uri "/runs/$RunId/task-stages" -AllPages:$AllPages

    return $result.data
}
