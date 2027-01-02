<#
.SYNOPSIS
    Updates pre-written policies in a policy set
.DESCRIPTION
    Moves pre-written policies of a policy set to the current version. Policies that are also in other policy sets change there, too.
    When one of the policies cannot be updated, none of them changes.
.PARAMETER PolicySetId
    The ID of the policy set (format: polset-xxxxx)
.PARAMETER PolicyIds
    The IDs of the policies (format: pol-xxxxx)
.EXAMPLE
    Update-TfcPolicySetPrewrittenPolicy -PolicySetId "polset-123" -PolicyIds "pol-1", "pol-2"
#>
function Update-TfcPolicySetPrewrittenPolicy {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetId,

        [Parameter(Mandatory = $true)]
        [string[]]$PolicyIds
    )

    $body = @{
        data = @($PolicyIds | ForEach-Object { @{ type = 'policies'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Policy set: $PolicySetId", "Update pre-written policies")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/actions/update-ootb-policies" -Method POST -Body $body | Out-Null
        return $true
    }
}
