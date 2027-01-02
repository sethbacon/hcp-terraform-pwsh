<#
.SYNOPSIS
    Lists the organizations that can use the registry of another one
.DESCRIPTION
    Shows which organizations can use the private modules or providers of an organization. The list is empty when the organization
    shares them with all organizations. Only for site administrators of Terraform Enterprise.
.PARAMETER Organization
    The name of the organization
.PARAMETER Type
    Whether to show who can use the modules or the providers
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAdminRegistryConsumer -Organization "my-org" -Type modules
#>
function Get-TfcAdminRegistryConsumer {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [ValidateSet('modules', 'providers')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/admin/organizations/$Organization/relationships/$($Type.ToLowerInvariant().TrimEnd('s'))-consumers" -AllPages:$AllPages
}
