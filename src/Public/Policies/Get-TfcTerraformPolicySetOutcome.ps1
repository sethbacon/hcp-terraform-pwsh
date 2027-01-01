<#
.SYNOPSIS
    Lists the policy sets of a Terraform policy evaluation
.DESCRIPTION
    Retrieves for each policy set how many of its policies passed and failed, with the address of the full results.
.PARAMETER EvaluationId
    The ID of the evaluation (format: tfpeval-xxxxx)
.PARAMETER Status
    Only list policy sets with a policy of this status
.PARAMETER EnforcementLevel
    Only list policy sets with a policy of this enforcement level
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcTerraformPolicySetOutcome -EvaluationId "tfpeval-123"
.EXAMPLE
    Get-TfcTerraformPolicySetOutcome -EvaluationId "tfpeval-123" -Status failed -EnforcementLevel mandatory
#>
function Get-TfcTerraformPolicySetOutcome {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$EvaluationId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('passed', 'failed', 'errored', 'unknown')]
        [string]$Status,

        [Parameter(Mandatory = $false)]
        [ValidateSet('advisory', 'mandatory', 'mandatory_overridable')]
        [string]$EnforcementLevel,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $filters = @()
    if ($Status) { $filters += "filter[0][status]=$Status" }
    if ($EnforcementLevel) { $filters += "filter[0][enforcement_level]=$EnforcementLevel" }

    $uri = "/tf-policy-evaluations/$EvaluationId/tf-policy-set-outcomes"
    if ($filters) { $uri += '?' + ($filters -join '&') }

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
