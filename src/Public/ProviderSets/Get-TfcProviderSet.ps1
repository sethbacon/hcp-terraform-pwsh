<#
.SYNOPSIS
    Lists the provider sets of an organization
.DESCRIPTION
    Retrieves the provider configurations that HCP Terraform adds to no-code workspaces.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER Organization
    The organization name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Search
    Only list provider sets with this text in their name
.EXAMPLE
    Get-TfcProviderSet -Organization "my-org"
.EXAMPLE
    (Get-TfcProviderSet -Organization "my-org" -AllPages).data | Where-Object { $_.attributes.name -like "aws*" }
#>
function Get-TfcProviderSet {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [string]$Search
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/provider-sets$(ConvertTo-FilterQuery @{ q = $Search })" -AllPages:$AllPages
}
