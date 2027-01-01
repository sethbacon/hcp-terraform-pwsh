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
        [int]$PageNumber = 1
    )

    if ($ProjectId) {
        Write-Verbose "Getting project: $ProjectId"
        return Invoke-TfcApi -Uri "/projects/$ProjectId"
    }

    if ($Name) {
        Write-Verbose "Getting project '$Name' from organization: $Organization"
        $response = Invoke-TfcApi -Uri "/organizations/$Organization/projects?filter%5Bnames%5D=$([uri]::EscapeDataString($Name))"
        $project = $response.data | Where-Object { $_.attributes.name -eq $Name } | Select-Object -First 1
        if (-not $project) {
            throw "Project '$Name' not found in organization '$Organization'"
        }
        return [PSCustomObject]@{ data = $project }
    }
    else {
        $uri = "/organizations/$Organization/projects?page%5Bsize%5D=$PageSize&page%5Bnumber%5D=$PageNumber"
        Write-Verbose "Getting projects for organization: $Organization"
        return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
    }
}
