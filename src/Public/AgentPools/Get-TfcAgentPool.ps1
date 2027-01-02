<#
.SYNOPSIS
    Gets agent pools for an organization
.DESCRIPTION
    Retrieves agent pools used for self-hosted Terraform execution
.PARAMETER Organization
    The organization name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Search
    Only list agent pools with this text in their name
.PARAMETER AllowedWorkspaceName
    Only list agent pools that this workspace may use
.PARAMETER AllowedProjectName
    Only list agent pools that this project may use
.PARAMETER AllowedStackName
    Only list agent pools that this Stack may use
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.EXAMPLE
    Get-TfcAgentPool -Organization "my-org"
.EXAMPLE
    Get-TfcAgentPool -Organization "my-org" -AllowedWorkspaceName "app-prod"
.OUTPUTS
    PSCustomObject representing agent pools
#>
function Get-TfcAgentPool {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [string]$AllowedWorkspaceName,

        [Parameter(Mandatory = $false)]
        [string]$AllowedProjectName,

        [Parameter(Mandatory = $false)]
        [string]$AllowedStackName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('name', '-name', 'created-at', '-created-at')]
        [string]$Sort
    )

    Write-Verbose "Getting agent pools for organization: $Organization"
    $uri = "/organizations/$Organization/agent-pools" + (ConvertTo-FilterQuery ([ordered]@{
        'q'                                = $Search
        'filter[allowed_workspaces][name]' = $AllowedWorkspaceName
        'filter[allowed_projects][name]'   = $AllowedProjectName
        'filter[allowed_stacks][name]'     = $AllowedStackName
        'sort'                             = $Sort
    }))
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
