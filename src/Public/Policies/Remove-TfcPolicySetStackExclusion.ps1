<#
.SYNOPSIS
    Stops excluding Stacks from a policy set
.DESCRIPTION
    HCP Terraform then enforces the policy set in these Stacks again.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER StackIds
    The IDs of the Stacks
.EXAMPLE
    Remove-TfcPolicySetStackExclusion -PolicySetId "polset-123" -StackIds "st-123", "st-456"
#>
function Remove-TfcPolicySetStackExclusion {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetId,

        [Parameter(Mandatory = $true)]
        [string[]]$StackIds
    )

    $body = @{
        data = @($StackIds | ForEach-Object { @{ type = 'stacks'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Stop excluding Stacks")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/relationships/stack-exclusions" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
