<#
.SYNOPSIS
    Gets a plan as JSON without its sensitive values
.DESCRIPTION
    Retrieves the JSON plan that HCP Terraform makes without the sensitive values. Only workspaces that encrypt their data with a
    key of the organization (HYOK) have one. Get-TfcPlanJson retrieves the full one.
.PARAMETER PlanId
    The ID of the plan
.PARAMETER RunId
    The ID of the run, in place of the one of the plan
.EXAMPLE
    Get-TfcPlanSanitized -PlanId "plan-123"
.EXAMPLE
    Get-TfcPlanSanitized -RunId "run-123"
#>
function Get-TfcPlanSanitized {
    [CmdletBinding(DefaultParameterSetName = 'Plan')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Plan')]
        [string]$PlanId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Run')]
        [string]$RunId
    )

    $uri = if ($RunId) { "/runs/$RunId/plan/sanitized-plan" } else { "/plans/$PlanId/sanitized-plan" }

    return Invoke-TfcApi -Uri "$uri"
}
