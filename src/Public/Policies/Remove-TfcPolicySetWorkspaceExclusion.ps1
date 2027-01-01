<#
.SYNOPSIS
    Stops excluding workspaces from a policy set
.DESCRIPTION
    HCP Terraform then enforces the policy set in these workspaces again.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER WorkspaceIds
    The IDs of the workspaces
.EXAMPLE
    Remove-TfcPolicySetWorkspaceExclusion -PolicySetId "polset-123" -WorkspaceIds "ws-123", "ws-456"
#>
function Remove-TfcPolicySetWorkspaceExclusion {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetId,

        [Parameter(Mandatory = $true)]
        [string[]]$WorkspaceIds
    )

    $body = @{
        data = @($WorkspaceIds | ForEach-Object { @{ type = 'workspaces'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Stop excluding workspaces")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/relationships/workspace-exclusions" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
