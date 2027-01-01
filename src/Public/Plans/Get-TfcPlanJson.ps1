<#
.SYNOPSIS
    Gets plan JSON output
.DESCRIPTION
    Retrieves the JSON representation of a plan for programmatic analysis
.PARAMETER PlanId
    The plan ID
.PARAMETER RunId
    The ID of the run, in place of the one of the plan
.EXAMPLE
    Get-TfcPlanJson -PlanId "plan-abc123"
.EXAMPLE
    Get-TfcPlanJson -RunId "run-abc123"
.OUTPUTS
    PSCustomObject representing the plan JSON
#>
function Get-TfcPlanJson {
    [CmdletBinding(DefaultParameterSetName = 'Plan')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Plan')]
        [string]$PlanId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Run')]
        [string]$RunId
    )

    $uri = if ($RunId) { "/runs/$RunId/plan/json-output" } else { "/plans/$PlanId/json-output" }

    Write-Verbose "Getting JSON output: $uri"
    return Invoke-TfcApi -Uri $uri
}
