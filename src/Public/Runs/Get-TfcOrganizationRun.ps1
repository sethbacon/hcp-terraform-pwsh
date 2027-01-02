<#
.SYNOPSIS
    Lists runs for an organization
.DESCRIPTION
    Retrieves runs across all workspaces in an organization
.PARAMETER Organization
    The organization name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER PageSize
    Number of items per page (1-100, default 20)
.PARAMETER PageNumber
    Page number to retrieve (default 1)
.PARAMETER Status
    Only list runs in one of these states, such as planned, applied or errored
.PARAMETER StatusGroup
    Only list runs in this group of states
.PARAMETER Operation
    Only list runs with one of these operations, such as plan_only, plan_and_apply, save_plan, refresh_only, destroy or empty_apply
.PARAMETER Source
    Only list runs from one of these sources, such as tfe-ui, tfe-api or tfe-configuration-version
.PARAMETER AgentPoolName
    Only list runs that used one of these agent pools
.PARAMETER WorkspaceName
    Only list runs of these workspaces
.PARAMETER Timeframe
    Only list runs of this year, such as 2027. The word year stands for the past year
.PARAMETER Search
    Only list runs with this text in the VCS user name, commit, run ID or message. HCP Terraform ignores it next to -SearchUser or -SearchCommit
.PARAMETER SearchUser
    Only list runs of this VCS user
.PARAMETER SearchCommit
    Only list runs of this commit
.EXAMPLE
    Get-TfcOrganizationRun -Organization "my-org"
.EXAMPLE
    Get-TfcOrganizationRun -Organization "my-org" -StatusGroup non_final -AllPages
.OUTPUTS
    PSCustomObject representing organization runs
#>
function Get-TfcOrganizationRun {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 100)]
        [int]$PageSize = 20,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber = 1,

        [Parameter(Mandatory = $false)]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [ValidateSet('non_final', 'final', 'discardable')]
        [string]$StatusGroup,

        [Parameter(Mandatory = $false)]
        [string[]]$Operation,

        [Parameter(Mandatory = $false)]
        [string[]]$Source,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentPoolName,

        [Parameter(Mandatory = $false)]
        [string[]]$WorkspaceName,

        [Parameter(Mandatory = $false)]
        [string]$Timeframe,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [string]$SearchUser,

        [Parameter(Mandatory = $false)]
        [string]$SearchCommit
    )

    $uri = "/organizations/$Organization/runs?page%5Bsize%5D=$PageSize&page%5Bnumber%5D=$PageNumber" +
        (ConvertTo-FilterQuery -Append ([ordered]@{
            'filter[status]'           = $Status
            'filter[status_group]'     = $StatusGroup
            'filter[operation]'        = $Operation
            'filter[source]'           = $Source
            'filter[agent_pool_names]' = $AgentPoolName
            'filter[workspace_names]'  = $WorkspaceName
            'filter[timeframe]'        = $Timeframe
            'search[basic]'            = $Search
            'search[user]'             = $SearchUser
            'search[commit]'           = $SearchCommit
        }))
    Write-Verbose "Getting runs for organization: $Organization"
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
