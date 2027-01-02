<#
.SYNOPSIS
    Gets projects for an organization
.DESCRIPTION
    Retrieves projects from a Terraform Cloud organization, or one project by its ID
.PARAMETER Organization
    The organization name
.PARAMETER Name
    Optional project name to get a specific project
.PARAMETER ProjectId
    The ID of a project (format: prj-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER PageSize
    Number of items per page (1-100, default 20)
.PARAMETER PageNumber
    Page number to retrieve (default 1)
.PARAMETER Search
    Only list projects with this text in their name
.PARAMETER CanCreateWorkspace
    Only list projects in which you can create workspaces
.PARAMETER CanUpdate
    Only list projects that you can change
.PARAMETER CanMoveStack
    Only list projects between which you can move Stacks
.PARAMETER Tag
    Only list projects with all of these tags: a hashtable with the keys and values, such as @{ env = "prod" }. An empty value stands for any value of that key
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.EXAMPLE
    Get-TfcProject -Organization "my-org"
.EXAMPLE
    Get-TfcProject -Organization "my-org" -Name "production"
.EXAMPLE
    Get-TfcProject -ProjectId "prj-abc123"
.OUTPUTS
    PSCustomObject representing the organization's projects
#>
function Get-TfcProject {
    [CmdletBinding(DefaultParameterSetName = 'Organization')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Organization')]
        [string]$Organization,

        [Parameter(Mandatory = $false, Position = 1, ParameterSetName = 'Organization')]
        [string]$Name,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$ProjectId,

        [Parameter(Mandatory = $false, ParameterSetName = 'Organization')]
        [switch]$AllPages,

        [Parameter(Mandatory = $false, Position = 2, ParameterSetName = 'Organization')]
        [ValidateRange(1, 100)]
        [int]$PageSize = 20,

        [Parameter(Mandatory = $false, Position = 3, ParameterSetName = 'Organization')]
        [int]$PageNumber = 1,

        [Parameter(Mandatory = $false, ParameterSetName = 'Organization')]
        [string]$Search,

        [Parameter(Mandatory = $false, ParameterSetName = 'Organization')]
        [switch]$CanCreateWorkspace,

        [Parameter(Mandatory = $false, ParameterSetName = 'Organization')]
        [switch]$CanUpdate,

        [Parameter(Mandatory = $false, ParameterSetName = 'Organization')]
        [switch]$CanMoveStack,

        [Parameter(Mandatory = $false, ParameterSetName = 'Organization')]
        [hashtable]$Tag,

        [Parameter(Mandatory = $false, ParameterSetName = 'Organization')]
        [ValidateSet('name', '-name')]
        [string]$Sort
    )

    if ($ProjectId) {
        Write-Verbose "Getting project: $ProjectId"
        return Invoke-TfcApi -Uri "/projects/$ProjectId"
    }

    if ($Name) {
        if ($Search -or $CanCreateWorkspace -or $CanUpdate -or $CanMoveStack -or $Tag -or $Sort) { throw "Search, CanCreateWorkspace, CanUpdate, CanMoveStack, Tag, Sort only work in a list, without Name" }
        Write-Verbose "Getting project '$Name' from organization: $Organization"
        $response = Invoke-TfcApi -Uri "/organizations/$Organization/projects?filter%5Bnames%5D=$([uri]::EscapeDataString($Name))"
        $project = $response.data | Where-Object { $_.attributes.name -eq $Name } | Select-Object -First 1
        if (-not $project) {
            throw "Project '$Name' not found in organization '$Organization'"
        }
        return [PSCustomObject]@{ data = $project }
    }
    else {
        $uri = "/organizations/$Organization/projects?page%5Bsize%5D=$PageSize&page%5Bnumber%5D=$PageNumber" +
            (ConvertTo-FilterQuery -Append ([ordered]@{
                'q'                                     = $Search
                'filter[permissions][create-workspace]' = if ($CanCreateWorkspace) { $true }
                'filter[permissions][update]'           = if ($CanUpdate) { $true }
                'filter[permissions][move-stack]'       = if ($CanMoveStack) { $true }
                'filter[tagged]'                        = $Tag
                'sort'                                  = $Sort
            }))
        Write-Verbose "Getting projects for organization: $Organization"
        return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
    }
}
