<#
.SYNOPSIS
    Gets policy evaluation tasks
.DESCRIPTION
    Retrieves policy evaluation tasks (OPA/Sentinel) for a task stage
.PARAMETER TaskStageId
    The ID of the task stage to get policy tasks for
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcPolicyEvaluationTask -TaskStageId "ts-123"
.OUTPUTS
    PSCustomObject array of policy evaluation tasks
#>
function Get-TfcPolicyEvaluationTask {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TaskStageId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Getting policy evaluation tasks for task stage: $TaskStageId"
    return Invoke-TfcApi -Uri "/task-stages/$TaskStageId/policy-evaluations" -AllPages:$AllPages
}
