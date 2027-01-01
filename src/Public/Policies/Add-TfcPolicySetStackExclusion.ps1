<#
.SYNOPSIS
    Excludes Stacks from a policy set
.DESCRIPTION
    HCP Terraform then does not enforce the policy set in these Stacks. Only a policy set of the kind
    tfpolicy can have Stacks. Show-TfcPolicySet -Include stack_exclusions lists them.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER StackIds
    The IDs of the Stacks
.EXAMPLE
    Add-TfcPolicySetStackExclusion -PolicySetId "polset-123" -StackIds "st-123", "st-456"
#>
function Add-TfcPolicySetStackExclusion {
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

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Exclude Stacks")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/relationships/stack-exclusions" -Method POST -Body $body | Out-Null
        return $true
    }
}
