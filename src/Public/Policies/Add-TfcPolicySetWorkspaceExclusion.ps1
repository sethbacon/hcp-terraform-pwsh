<#
.SYNOPSIS
    Excludes workspaces from a policy set
.DESCRIPTION
    HCP Terraform then does not enforce the policy set in these workspaces.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER WorkspaceIds
    The IDs of the workspaces
.EXAMPLE
    Add-TfcPolicySetWorkspaceExclusion -PolicySetId "polset-123" -WorkspaceIds "ws-123", "ws-456"
#>
function Add-TfcPolicySetWorkspaceExclusion {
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

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Exclude workspaces")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/relationships/workspace-exclusions" -Method POST -Body $body | Out-Null
        return $true
    }
}
