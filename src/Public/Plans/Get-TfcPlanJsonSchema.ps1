<#
.SYNOPSIS
    Gets the provider schemas of a plan
.DESCRIPTION
    Retrieves the schemas of the providers in a plan as JSON, like 'terraform providers schema -json'. Programs that read the JSON
    of a plan need them to know the type of each attribute.
.PARAMETER PlanId
    The plan ID
.PARAMETER RunId
    The ID of the run, in place of the one of the plan
.EXAMPLE
    Get-TfcPlanJsonSchema -PlanId "plan-123"
.EXAMPLE
    (Get-TfcPlanJsonSchema -RunId "run-123").provider_schemas
#>
function Get-TfcPlanJsonSchema {
    [CmdletBinding(DefaultParameterSetName = 'Plan')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Plan')]
        [string]$PlanId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Run')]
        [string]$RunId
    )

    $uri = if ($RunId) { "/runs/$RunId/plan/json-schema" } else { "/plans/$PlanId/json-schema" }

    return Invoke-TfcApi -Uri $uri
}
