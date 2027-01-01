<#
.SYNOPSIS
    Lists GPG keys for a registry
.DESCRIPTION
    Retrieves GPG keys for a given registry namespace
.PARAMETER RegistryName
    The registry name (e.g., "private")
.PARAMETER Namespace
    The namespace (organization name)
.PARAMETER PageSize
    Number of items per page (1-100, default 20)
.PARAMETER PageNumber
    Page number to retrieve (default 1)
.EXAMPLE
    Get-TfcGPGKey -RegistryName "private" -Namespace "my-org"
.OUTPUTS
    PSCustomObject representing GPG keys
#>
function Get-TfcGPGKey {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$RegistryName,

        [Parameter(Mandatory = $true)]
        [string]$Namespace,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 100)]
        [int]$PageSize = 20,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber = 1
    )

    Initialize-TfcConnection
    $baseUrl = $script:TfcApiBaseUri -replace '/api/v2', ''
    $uri = "$baseUrl/api/registry/$RegistryName/v2/gpg-keys?filter%5Bnamespace%5D=$Namespace&page%5Bsize%5D=$PageSize&page%5Bnumber%5D=$PageNumber"
    Write-Verbose "Getting GPG keys for registry: $RegistryName, namespace: $Namespace"
    return Invoke-TfcApi -Uri $uri
}
