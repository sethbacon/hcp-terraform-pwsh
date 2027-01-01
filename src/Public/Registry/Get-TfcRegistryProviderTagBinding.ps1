<#
.SYNOPSIS
    Lists the tags of a provider
.DESCRIPTION
    Retrieves the tags of a provider in the registry of an organization.
.PARAMETER ProviderId
    The ID of the provider (format: prov-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryProviderTagBinding -ProviderId "prov-123"
#>
function Get-TfcRegistryProviderTagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProviderId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/registry-providers/$ProviderId/tag-bindings" -AllPages:$AllPages
}
