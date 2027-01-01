<#
.SYNOPSIS
    Search for registry modules
.DESCRIPTION
    Searches the private registry of an organization for modules matching the query
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER Query
    Search query string
.PARAMETER Provider
    Filter by provider (e.g., "aws", "azurerm")
.PARAMETER PageSize
    Number of results per page (default: 20)
.PARAMETER PageNumber
    Page number to retrieve (default: 1)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Find-TfcRegistryModule -OrganizationName "my-org" -Query "vpc"
.EXAMPLE
    Find-TfcRegistryModule -OrganizationName "my-org" -Query "vpc" -Provider "aws"
.OUTPUTS
    PSCustomObject representing search results
#>
function Find-TfcRegistryModule {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string]$Provider,

        [Parameter(Mandatory = $false)]
        [int]$PageSize = 20,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber = 1,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    try {
        Initialize-TfcConnection

        $queryParams = @(
            "q=$([System.Uri]::EscapeDataString($Query))"
            "page%5Bnumber%5D=$PageNumber"
            "page%5Bsize%5D=$PageSize"
        )

        if ($Provider) {
            $queryParams += "filter%5Bprovider%5D=$Provider"
        }

        $queryString = $queryParams -join "&"

        $uri = "/organizations/$OrganizationName/registry-modules?$queryString"

        Write-Verbose "Searching for modules with query: $Query"
        return Invoke-TfcApi -Uri $uri -Method GET -AllPages:$AllPages
    }
    catch {
        throw "Failed to search modules: $($_.Exception.Message)"
    }
}
