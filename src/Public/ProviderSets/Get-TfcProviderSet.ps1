<#
.SYNOPSIS
    Lists the provider sets of an organization
.DESCRIPTION
    Retrieves the provider configurations that HCP Terraform adds to no-code workspaces.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER Organization
    The organization name
.PARAMETER Query
    Only list provider sets with this text in their name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcProviderSet -Organization "my-org"
.EXAMPLE
    (Get-TfcProviderSet -Organization "my-org" -Query "aws" -AllPages).data.attributes.name
#>
function Get-TfcProviderSet {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $uri = "/organizations/$Organization/provider-sets" + (ConvertTo-FilterQuery @{ q = $Query })

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
