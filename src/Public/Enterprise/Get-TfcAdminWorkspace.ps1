<#
.SYNOPSIS
    Lists the workspaces of all organizations
.DESCRIPTION
    Shows the workspaces of all organizations of Terraform Enterprise. Only for site administrators of Terraform Enterprise.
.PARAMETER WorkspaceId
    The ID of one workspace (format: ws-xxxxx)
.PARAMETER Search
    Only workspaces with this text in their name or the name of their organization
.PARAMETER RunStatus
    Only workspaces whose current run has one of these statuses
.PARAMETER Sort
    Sort by name, current-run.created-at or latest-change-at. A minus sign in front reverses the order
.PARAMETER Include
    Also return these related objects, under "included": organization, organization.owners or current_run
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAdminWorkspace -Search "network" -AllPages
.EXAMPLE
    Get-TfcAdminWorkspace -WorkspaceId "ws-abc123" -Include organization
#>
function Get-TfcAdminWorkspace {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Search,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('pending', 'plan_queued', 'planning', 'planned', 'confirmed', 'apply_queued', 'applying', 'applied', 'discarded', 'errored', 'canceled', 'cost_estimating', 'cost_estimated', 'policy_checking', 'policy_override', 'policy_soft_failed', 'policy_checked', 'planned_and_finished')]
        [string[]]$RunStatus,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('name', '-name', 'current-run.created-at', '-current-run.created-at', 'latest-change-at', '-latest-change-at')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [ValidateSet('organization', 'organization.owners', 'current_run')]
        [string[]]$Include,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllPages
    )

    if ($WorkspaceId) { return Invoke-TfcApi -Uri "/admin/workspaces/$WorkspaceId$(ConvertTo-FilterQuery @{ include = $Include })" }

    $query = ConvertTo-FilterQuery ([ordered]@{ q = $Search; 'filter[current_run][status]' = $RunStatus; sort = $Sort; include = $Include })
    return Invoke-TfcApi -Uri "/admin/workspaces$query" -AllPages:$AllPages
}
