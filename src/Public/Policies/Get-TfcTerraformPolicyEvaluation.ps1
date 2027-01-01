<#
.SYNOPSIS
    Lists the Terraform policy evaluations of a run
.DESCRIPTION
    Retrieves the evaluations of policy sets of the kind tfpolicy, one for each stage of the run. Get-TfcPolicyEvaluationTask
    retrieves those of OPA and Sentinel.
.PARAMETER RunId
    The ID of the run
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcTerraformPolicyEvaluation -RunId "run-123"
#>
function Get-TfcTerraformPolicyEvaluation {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$RunId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/runs/$RunId/tf-policy-evaluations" -AllPages:$AllPages
}
