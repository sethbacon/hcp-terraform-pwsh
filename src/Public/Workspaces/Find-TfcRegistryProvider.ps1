<#
.SYNOPSIS
    Search for registry providers
.DESCRIPTION
    Searches the private registry of an organization for providers matching the query
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER Query
    Search query string
.PARAMETER PageSize
    Number of results per page (default: 20)
.PARAMETER PageNumber
    Page number to retrieve (default: 1)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Find-TfcRegistryProvider -OrganizationName "my-org" -Query "aws"
.OUTPUTS
    PSCustomObject representing search results
#>
function Find-TfcRegistryProvider {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [int]$PageSize = 20,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber = 1,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    try {
        Initialize-TfcConnection

        $queryString = "q=$([System.Uri]::EscapeDataString($Query))&page%5Bnumber%5D=$PageNumber&page%5Bsize%5D=$PageSize"

        $uri = "/organizations/$OrganizationName/registry-providers?$queryString"

        Write-Verbose "Searching for providers with query: $Query"
        return Invoke-TfcApi -Uri $uri -Method GET -AllPages:$AllPages
    }
    catch {
        throw "Failed to search providers: $($_.Exception.Message)"
    }
}
