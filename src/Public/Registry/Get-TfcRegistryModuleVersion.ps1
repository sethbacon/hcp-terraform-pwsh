<#
.SYNOPSIS
    List registry module versions
.DESCRIPTION
    Lists all versions of a registry module
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER RegistryName
    The registry name (e.g., "private")
.PARAMETER Namespace
    The namespace of the module
.PARAMETER Name
    The name of the module
.PARAMETER Provider
    The provider name
.PARAMETER Tag
    Only list versions with all of these tags: a hashtable with the keys and values, such as @{ env = "prod" }. An empty value stands for any value of that key
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryModuleVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-namespace" -Name "vpc" -Provider "aws"
.OUTPUTS
    PSCustomObject representing module versions
#>
function Get-TfcRegistryModuleVersion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$RegistryName,

        [Parameter(Mandatory = $true)]
        [string]$Namespace,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Provider,

        [Parameter(Mandatory = $false)]
        [hashtable]$Tag,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    try {
        Initialize-TfcConnection
        $uri = "/organizations/$OrganizationName/registry-modules/$RegistryName/$Namespace/$Name/$Provider/versions" + (ConvertTo-FilterQuery @{ 'filter[tagged]' = $Tag })
        Write-Verbose "Getting versions for module: $Namespace/$Name/$Provider"
        return Invoke-TfcApi -Uri $uri -Method GET -AllPages:$AllPages
    }
    catch {
        throw "Failed to get module versions: $($_.Exception.Message)"
    }
}
