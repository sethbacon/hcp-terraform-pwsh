<#
.SYNOPSIS
    Attaches a policy set to Stacks
.DESCRIPTION
    Attaches the policy set to these Stacks and keeps the existing ones. Only a policy set of the kind tfpolicy can have Stacks.
    Show-TfcPolicySet -Include stacks lists them.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER StackIds
    The IDs of the Stacks
.EXAMPLE
    Set-TfcPolicySetStack -PolicySetId "polset-123" -StackIds "st-123", "st-456"
#>
function Set-TfcPolicySetStack {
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

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Attach Stacks")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/relationships/stacks" -Method POST -Body $body | Out-Null
        return $true
    }
}
