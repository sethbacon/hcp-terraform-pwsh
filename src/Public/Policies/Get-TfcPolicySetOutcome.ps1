<#
.SYNOPSIS
    Lists policy set outcomes for a policy evaluation
.DESCRIPTION
    Retrieves policy set outcomes for a specific policy evaluation
.PARAMETER PolicyEvaluationId
    The policy evaluation ID
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER PageSize
    Number of items per page (1-100, default 20)
.PARAMETER PageNumber
    Page number to retrieve (default 1)
.PARAMETER Status
    Only list outcomes with this result
.PARAMETER EnforcementLevel
    Only list outcomes with this enforcement level. HCP Terraform uses it only together with -Status passed or failed
.EXAMPLE
    Get-TfcPolicySetOutcome -PolicyEvaluationId "poleval-abc123"
.EXAMPLE
    Get-TfcPolicySetOutcome -PolicyEvaluationId "poleval-123" -Status failed
.OUTPUTS
    PSCustomObject representing policy set outcomes
#>
function Get-TfcPolicySetOutcome {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicyEvaluationId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 100)]
        [int]$PageSize = 20,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber = 1,

        [Parameter(Mandatory = $false)]
        [ValidateSet('passed', 'failed', 'errored')]
        [string]$Status,

        [Parameter(Mandatory = $false)]
        [ValidateSet('advisory', 'mandatory')]
        [string]$EnforcementLevel
    )

    $uri = "/policy-evaluations/$PolicyEvaluationId/policy-set-outcomes?page%5Bsize%5D=$PageSize&page%5Bnumber%5D=$PageNumber" +
        (ConvertTo-FilterQuery -Append ([ordered]@{
            'filter[0][status]'           = $Status
            'filter[0][enforcementLevel]' = $EnforcementLevel
        }))
    Write-Verbose "Getting policy set outcomes for evaluation: $PolicyEvaluationId"
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
