<#
.SYNOPSIS
    Lists all organizations of Terraform Enterprise
.DESCRIPTION
    Shows the organizations of Terraform Enterprise, also those that you are not a member of, with their limits and what they share.
    Only for site administrators of Terraform Enterprise.
.PARAMETER Organization
    The name of one organization
.PARAMETER Search
    Only organizations with this text in their name or notification email
.PARAMETER Name
    Only organizations with this text in their name. -Search has precedence
.PARAMETER Email
    Only organizations with this text in their notification email. -Search has precedence
.PARAMETER SharesModules
    $true lists only organizations that share modules, $false only the others
.PARAMETER SharesProviders
    $true lists only organizations that share providers, $false only the others
.PARAMETER IncludeOwners
    Also return the owners, under "included"
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAdminOrganization -AllPages
.EXAMPLE
    Get-TfcAdminOrganization -Organization "my-org" -IncludeOwners
.EXAMPLE
    Get-TfcAdminOrganization -SharesModules $true
#>
function Get-TfcAdminOrganization {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Name')]
        [string]$Organization,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Search,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Name,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Email,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Nullable[bool]]$SharesModules,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Nullable[bool]]$SharesProviders,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeOwners,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllPages
    )

    $include = if ($IncludeOwners) { 'owners' }
    if ($Organization) { return Invoke-TfcApi -Uri "/admin/organizations/$Organization$(ConvertTo-FilterQuery @{ include = $include })" }

    $query = ConvertTo-FilterQuery ([ordered]@{
            q                           = $Search
            'q[name]'                   = $Name
            'q[email]'                  = $Email
            'filter[module_producer]'   = $SharesModules
            'filter[provider_producer]' = $SharesProviders
            include                     = $include
        })
    return Invoke-TfcApi -Uri "/admin/organizations$query" -AllPages:$AllPages
}
