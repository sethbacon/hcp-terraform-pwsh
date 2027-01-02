<#
.SYNOPSIS
    Gets plan JSON output
.DESCRIPTION
    Retrieves the JSON representation of a plan for programmatic analysis
.PARAMETER PlanId
    The plan ID
.PARAMETER RunId
    The ID of the run, in place of the one of the plan
.PARAMETER Redacted
    Get the version that HCP Terraform makes without sensitive values
.EXAMPLE
    Get-TfcPlanJson -PlanId "plan-abc123"
.EXAMPLE
    Get-TfcPlanJson -PlanId "plan-abc123" -Redacted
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
        [string]$RunId,

        [Parameter(Mandatory = $false, ParameterSetName = 'Plan')]
        [switch]$Redacted
    )

    $uri = if ($RunId) { "/runs/$RunId/plan/json-output" } else { "/plans/$PlanId/json-output$(if ($Redacted) { '-redacted' })" }

    Write-Verbose "Getting JSON output: $uri"
    return Invoke-TfcApi -Uri $uri
}
