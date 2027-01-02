<#
.SYNOPSIS
    List registry provider versions
.DESCRIPTION
    Lists all versions of a registry provider
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER RegistryName
    The registry name
.PARAMETER Namespace
    The namespace of the provider
.PARAMETER Name
    The name of the provider
.PARAMETER Tag
    Only list versions with all of these tags: a hashtable with the keys and values, such as @{ env = "prod" }. An empty value stands for any value of that key
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryProviderVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "hashicorp" -Name "aws"
.OUTPUTS
    PSCustomObject representing provider versions
#>
function Get-TfcRegistryProviderVersion {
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

        [Parameter(Mandatory = $false)]
        [hashtable]$Tag,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    try {
        Initialize-TfcConnection
        $uri = "/organizations/$OrganizationName/registry-providers/$RegistryName/$Namespace/$Name/versions" + (ConvertTo-FilterQuery @{ 'filter[tagged]' = $Tag })
        Write-Verbose "Getting versions for provider: $Namespace/$Name"
        return Invoke-TfcApi -Uri $uri -Method GET -AllPages:$AllPages
    }
    catch {
        throw "Failed to get provider versions: $($_.Exception.Message)"
    }
}
