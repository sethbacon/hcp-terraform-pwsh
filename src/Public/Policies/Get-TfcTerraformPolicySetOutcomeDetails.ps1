<#
.SYNOPSIS
    Gets the outcome of one policy set of a Terraform policy evaluation
.DESCRIPTION
    Retrieves how many policies of the policy set passed and failed, with the address of the full results.
.PARAMETER OutcomeId
    The ID of the policy set outcome (format: tfpsout-xxxxx)
.EXAMPLE
    Get-TfcTerraformPolicySetOutcomeDetails -OutcomeId "tfpsout-123"
#>
function Get-TfcTerraformPolicySetOutcomeDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OutcomeId
    )

    return Invoke-TfcApi -Uri "/tf-policy-set-outcomes/$OutcomeId"
}
