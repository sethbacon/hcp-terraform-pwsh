<#
.SYNOPSIS
    Gets a policy evaluation of a Stack
.DESCRIPTION
    Retrieves the status of a policy evaluation, and how many policies passed and failed for the plan of a deployment.
.PARAMETER StackPolicyEvaluationId
    The ID of the policy evaluation (format: speval-xxxxx)
.EXAMPLE
    Get-TfcStackPolicyEvaluation -StackPolicyEvaluationId "speval-123"
#>
function Get-TfcStackPolicyEvaluation {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackPolicyEvaluationId
    )

    return Invoke-TfcApi -Uri "/stack-policy-evaluations/$StackPolicyEvaluationId"
}
