<#
.SYNOPSIS
    Gets one Terraform policy evaluation
.DESCRIPTION
    Retrieves the status of an evaluation, how many policies passed and failed, and whether it can be overridden.
.PARAMETER EvaluationId
    The ID of the evaluation (format: tfpeval-xxxxx)
.PARAMETER Include
    Related objects to add to the answer, under included
.EXAMPLE
    Get-TfcTerraformPolicyEvaluationDetails -EvaluationId "tfpeval-123"
#>
function Get-TfcTerraformPolicyEvaluationDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$EvaluationId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('tf_policy_set_outcomes')]
        [string[]]$Include
    )

    return Invoke-TfcApi -Uri "/tf-policy-evaluations/$EvaluationId$(ConvertTo-FilterQuery @{ include = $Include })"
}
