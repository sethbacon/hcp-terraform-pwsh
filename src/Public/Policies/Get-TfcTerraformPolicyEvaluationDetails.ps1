<#
.SYNOPSIS
    Gets one Terraform policy evaluation
.DESCRIPTION
    Retrieves the status of an evaluation, how many policies passed and failed, and whether it can be overridden.
.PARAMETER EvaluationId
    The ID of the evaluation (format: tfpeval-xxxxx)
.EXAMPLE
    Get-TfcTerraformPolicyEvaluationDetails -EvaluationId "tfpeval-123"
#>
function Get-TfcTerraformPolicyEvaluationDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$EvaluationId
    )

    return Invoke-TfcApi -Uri "/tf-policy-evaluations/$EvaluationId"
}
