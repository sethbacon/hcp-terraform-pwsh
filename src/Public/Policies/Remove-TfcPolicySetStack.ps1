<#
.SYNOPSIS
    Detaches a policy set from Stacks
.DESCRIPTION
    HCP Terraform then does not enforce the policy set in these Stacks any more.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER StackIds
    The IDs of the Stacks
.EXAMPLE
    Remove-TfcPolicySetStack -PolicySetId "polset-123" -StackIds "st-123", "st-456"
#>
function Remove-TfcPolicySetStack {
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

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Detach Stacks")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/relationships/stacks" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
