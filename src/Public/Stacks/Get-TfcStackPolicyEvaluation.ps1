<#
.SYNOPSIS
    Gets a policy evaluation of a Stack
.DESCRIPTION
    Retrieves the status of a policy evaluation, and how many policies passed and failed for the plan of a deployment.
.PARAMETER StackPolicyEvaluationId
    The ID of the policy evaluation (format: speval-xxxxx)
.PARAMETER Include
    Related objects to add to the answer, under included
.EXAMPLE
    Get-TfcStackPolicyEvaluation -StackPolicyEvaluationId "speval-123"
#>
function Get-TfcStackPolicyEvaluation {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackPolicyEvaluationId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('stack_policy_set_outcomes')]
        [string[]]$Include
    )

    return Invoke-TfcApi -Uri "/stack-policy-evaluations/$StackPolicyEvaluationId$(ConvertTo-FilterQuery @{ include = $Include })"
}
