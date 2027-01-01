<#
.SYNOPSIS
    Lists group member roles for a resource
.DESCRIPTION
    Retrieves group member roles for a specific resource type and ID
.PARAMETER ResourceType
    The resource type (e.g., "organizations", "projects", "workspaces")
.PARAMETER ResourceId
    The resource ID
.PARAMETER Search
    Only list groups with this text in their name
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcGroupMemberRole -ResourceType "organizations" -ResourceId "org-abc123"
.OUTPUTS
    PSCustomObject representing group member roles
#>
function Get-TfcGroupMemberRole {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet("organizations", "projects", "workspaces")]
        [string]$ResourceType,

        [Parameter(Mandatory = $true)]
        [string]$ResourceId,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [ValidateSet('name', '-name')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Getting group member roles for $ResourceType/$ResourceId"
    $uri = "/member-roles/$ResourceType/$ResourceId" + (ConvertTo-FilterQuery ([ordered]@{
        'q'    = $Search
        'sort' = $Sort
    }))
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
