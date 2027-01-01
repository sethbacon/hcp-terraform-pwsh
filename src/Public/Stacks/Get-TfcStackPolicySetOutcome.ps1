<#
.SYNOPSIS
    Lists the policy sets of a policy evaluation of a Stack
.DESCRIPTION
    Retrieves for each policy set how many of its policies passed and failed.
.PARAMETER StackPolicyEvaluationId
    The ID of the policy evaluation (format: speval-xxxxx)
.PARAMETER Status
    Only list policy sets with a policy that has this status
.PARAMETER EnforcementLevel
    Only list policy sets with a policy that has this enforcement level. This needs Status
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcStackPolicySetOutcome -StackPolicyEvaluationId "speval-123"
.EXAMPLE
    Get-TfcStackPolicySetOutcome -StackPolicyEvaluationId "speval-123" -Status "failed" -EnforcementLevel "mandatory"
#>
function Get-TfcStackPolicySetOutcome {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackPolicyEvaluationId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('passed', 'failed', 'errored')]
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

    $uri = "/stack-policy-evaluations/$StackPolicyEvaluationId/stack-policy-set-outcomes"
    if ($filters) { $uri += '?' + ($filters -join '&') }

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
