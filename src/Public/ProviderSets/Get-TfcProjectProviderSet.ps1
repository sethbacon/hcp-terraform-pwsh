<#
.SYNOPSIS
    Lists the provider sets of a project
.DESCRIPTION
    Retrieves the provider sets of one project.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProjectId
    The ID of the project (format: prj-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcProjectProviderSet -ProjectId "prj-123"
#>
function Get-TfcProjectProviderSet {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/projects/$ProjectId/provider-sets" -AllPages:$AllPages
}
