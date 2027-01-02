<#
.SYNOPSIS
    Lists the runs of all organizations
.DESCRIPTION
    Shows the runs of all organizations of Terraform Enterprise. Only for site administrators of Terraform Enterprise.
.PARAMETER Search
    Only runs with this text in their ID, or in the name of their workspace, organization or repository
.PARAMETER Status
    Only runs with one of these statuses
.PARAMETER From
    Only runs that were created at or after this time
.PARAMETER To
    Only runs that were created at or before this time
.PARAMETER Include
    Also return these related objects, under "included": workspace, workspace.organization or workspace.organization.owners
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAdminRun -Status pending, plan_queued -Include workspace -AllPages
.EXAMPLE
    Get-TfcAdminRun -From (Get-Date).AddDays(-1)
#>
function Get-TfcAdminRun {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [ValidateSet('pending', 'plan_queued', 'planning', 'planned', 'confirmed', 'apply_queued', 'applying', 'applied', 'discarded', 'errored', 'canceled', 'cost_estimating', 'cost_estimated', 'policy_checking', 'policy_override', 'policy_soft_failed', 'policy_checked', 'planned_and_finished')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [datetime]$From,

        [Parameter(Mandatory = $false)]
        [datetime]$To,

        [Parameter(Mandatory = $false)]
        [ValidateSet('workspace', 'workspace.organization', 'workspace.organization.owners')]
        [string[]]$Include,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $query = ConvertTo-FilterQuery ([ordered]@{ q = $Search; 'filter[status]' = $Status; 'filter[from]' = $From; 'filter[to]' = $To; include = $Include })
    return Invoke-TfcApi -Uri "/admin/runs$query" -AllPages:$AllPages
}
