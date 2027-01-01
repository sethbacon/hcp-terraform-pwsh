<#
.SYNOPSIS
    Gets detailed policy evaluation information
.DESCRIPTION
    Retrieves a specific policy evaluation. Get-TfcPolicySetOutcome shows its results.
.PARAMETER PolicyEvaluationId
    The ID of the policy evaluation to retrieve
.EXAMPLE
    Get-TfcPolicyEvaluationDetails -PolicyEvaluationId "poleval-123"
.OUTPUTS
    PSCustomObject with detailed policy evaluation information
#>
function Get-TfcPolicyEvaluationDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicyEvaluationId
    )

    Write-Verbose "Getting detailed policy evaluation: $PolicyEvaluationId"
    return Invoke-TfcApi -Uri "/policy-evaluations/$PolicyEvaluationId"
}
