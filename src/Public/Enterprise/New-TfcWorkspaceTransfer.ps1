<#
.SYNOPSIS
    Moves a workspace to another organization
.DESCRIPTION
    Copies a workspace with its runs, states, variables and tags to another organization. Then the transfer waits until
    Resume-TfcWorkspaceTransfer approves it, and deletes the workspace in the old organization. The new workspace keeps the ID.
    Connections to a repository, SSH keys, variable sets, notifications, run triggers, agent pools, run tasks and team access are not
    copied. It needs a user token of a site administrator or of an owner of both organizations. Only in Terraform Enterprise.
.PARAMETER WorkspaceId
    The ID of the workspace to move (format: ws-xxxxx). It must not be locked
.PARAMETER DestinationOrganizationId
    The ID of the other organization (format: org-xxxxx), data.attributes.external-id of Get-TfcOrganization
.PARAMETER DestinationProjectId
    The ID of a project in the other organization (format: prj-xxxxx)
.PARAMETER NamePrefix
    A text to put before the name of the workspace
.PARAMETER NameSuffix
    A text to put after the name of the workspace
.PARAMETER HistorySince
    Only copy runs and states after this time. The default is all
.PARAMETER SkipVariables
    Do not copy the variables
.PARAMETER SkipPolicySets
    Do not connect policy sets that have the same name in the other organization
.PARAMETER CleanupOnFailure
    Delete the new workspace when the transfer fails
.PARAMETER AutoApprove
    Delete the workspace in the old organization without waiting for an approval
.EXAMPLE
    New-TfcWorkspaceTransfer -WorkspaceId "ws-abc123" -DestinationOrganizationId "org-abc123" -DestinationProjectId "prj-abc123"
#>
function New-TfcWorkspaceTransfer {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [string]$DestinationOrganizationId,

        [Parameter(Mandatory = $true)]
        [string]$DestinationProjectId,

        [Parameter(Mandatory = $false)]
        [string]$NamePrefix,

        [Parameter(Mandatory = $false)]
        [string]$NameSuffix,

        [Parameter(Mandatory = $false)]
        [datetime]$HistorySince,

        [Parameter(Mandatory = $false)]
        [switch]$SkipVariables,

        [Parameter(Mandatory = $false)]
        [switch]$SkipPolicySets,

        [Parameter(Mandatory = $false)]
        [switch]$CleanupOnFailure,

        [Parameter(Mandatory = $false)]
        [switch]$AutoApprove
    )

    $attributes = @{}
    if ($NamePrefix) { $attributes['workspace-prefix'] = $NamePrefix }
    if ($NameSuffix) { $attributes['workspace-suffix'] = $NameSuffix }
    if ($HistorySince) { $attributes['history-cutoff'] = $HistorySince.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ') }
    if ($SkipVariables) { $attributes['variable-mode'] = 'skip' }
    if ($SkipPolicySets) { $attributes['policy-set-mode'] = 'skip' }
    if ($CleanupOnFailure) { $attributes['cleanup-on-failure'] = $true }
    if ($AutoApprove) { $attributes['approval-mode'] = 'auto' }

    $body = @{
        data = @{
            type          = 'workspace-transfers'
            attributes    = $attributes
            relationships = @{
                'source-workspace'         = @{ data = @{ type = 'workspaces'; id = $WorkspaceId } }
                'destination-organization' = @{ data = @{ type = 'organizations'; id = $DestinationOrganizationId } }
                'destination-project'      = @{ data = @{ type = 'projects'; id = $DestinationProjectId } }
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Move to organization $DestinationOrganizationId")) {
        return Invoke-TfcApi -Uri '/workspace-transfers' -Method POST -Body $body
    }
}
