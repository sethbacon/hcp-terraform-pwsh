<#
.SYNOPSIS
    Lists the tags of an organization
.DESCRIPTION
    Retrieves the tags that exist in an organization. Each one has its ID, its name and the number of workspaces that use it.
.PARAMETER OrganizationName
    The organization name
.PARAMETER AllPages
    Retrieve all pages of results. Without it, HCP Terraform returns the first 20 tags.
.PARAMETER Search
    Only list tags with this text in their name
.PARAMETER ExcludeWorkspaceId
    Leave out the tags of this workspace
.EXAMPLE
    Get-TfcOrganizationTag -OrganizationName "my-org"
.EXAMPLE
    (Get-TfcOrganizationTag -OrganizationName "my-org" -AllPages).data | Where-Object { $_.attributes.name -eq "production" }
#>
function Get-TfcOrganizationTag {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [string]$ExcludeWorkspaceId
    )

    Initialize-TfcConnection
    Write-Verbose "Listing all tags for organization: $OrganizationName"
    $uri = "/organizations/$OrganizationName/tags" + (ConvertTo-FilterQuery ([ordered]@{
        'q'                             = $Search
        'filter[exclude][taggable][id]' = $ExcludeWorkspaceId
    }))
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
