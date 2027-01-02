<#
.SYNOPSIS
    Gets workspaces from an organization
.DESCRIPTION
    Retrieves workspaces from a Terraform Cloud organization
.PARAMETER Organization
    The organization name
.PARAMETER Name
    Optional workspace name to get a specific workspace
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER PageSize
    Number of items per page (1-100, default 20)
.PARAMETER PageNumber
    Page number to retrieve (default 1)
.PARAMETER Search
    Only list workspaces with a name like this text
.PARAMETER NamePattern
    Only list workspaces whose name matches this pattern, with * at the start, the end or both, such as *-prod
.PARAMETER ProjectId
    Only list workspaces of this project
.PARAMETER Tag
    Only list workspaces with all of these tags: a hashtable with the keys and values, such as @{ env = "prod" }. An empty value stands for any value of that key
.PARAMETER TagName
    Only list workspaces with all of these tags, for tags without a value
.PARAMETER ExcludeTagName
    Leave out workspaces with any of these tags
.PARAMETER CurrentRunStatus
    Only list workspaces whose current run is in one of these states
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.EXAMPLE
    Get-TfcWorkspace -Organization "my-org"
.EXAMPLE
    Get-TfcWorkspace -Organization "my-org" -Name "my-workspace"
.EXAMPLE
    Get-TfcWorkspace -Organization "my-org" -AllPages
.EXAMPLE
    Get-TfcWorkspace -Organization "my-org" -Tag @{ env = "prod" } -CurrentRunStatus errored -AllPages
.OUTPUTS
    PSCustomObject or array of PSCustomObjects representing workspaces
#>
function Get-TfcWorkspace {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 100)]
        [int]$PageSize = 20,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber = 1,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [string]$NamePattern,

        [Parameter(Mandatory = $false)]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [hashtable]$Tag,

        [Parameter(Mandatory = $false)]
        [string[]]$TagName,

        [Parameter(Mandatory = $false)]
        [string[]]$ExcludeTagName,

        [Parameter(Mandatory = $false)]
        [string[]]$CurrentRunStatus,

        [Parameter(Mandatory = $false)]
        [ValidateSet('name', '-name', 'current-run.created-at', '-current-run.created-at', 'latest-change-at', '-latest-change-at')]
        [string]$Sort
    )

    if ($Name) {
        if ($Search -or $NamePattern -or $ProjectId -or $Tag -or $TagName -or $ExcludeTagName -or $CurrentRunStatus -or $Sort) { throw "Search, NamePattern, ProjectId, Tag, TagName, ExcludeTagName, CurrentRunStatus, Sort only work in a list, without Name" }
        Write-Verbose "Getting workspace: $Organization/$Name"
        return Invoke-TfcApi -Uri "/organizations/$Organization/workspaces/$Name"
    }
    else {
        $uri = "/organizations/$Organization/workspaces?page%5Bsize%5D=$PageSize&page%5Bnumber%5D=$PageNumber" +
            (ConvertTo-FilterQuery -Append ([ordered]@{
                'search[name]'                = $Search
                'search[wildcard-name]'       = $NamePattern
                'filter[project][id]'         = $ProjectId
                'filter[tagged]'              = $Tag
                'search[tags]'                = $TagName
                'search[exclude-tags]'        = $ExcludeTagName
                'filter[current-run][status]' = $CurrentRunStatus
                'sort'                        = $Sort
            }))
        Write-Verbose "Getting workspaces for organization: $Organization"
        return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
    }
}
