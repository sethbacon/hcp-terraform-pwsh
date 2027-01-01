<#
.SYNOPSIS
    Lists the tags of a provider version
.DESCRIPTION
    Retrieves the tags of a provider version in the registry of an organization.
.PARAMETER ProviderVersionId
    The ID of the provider version (format: provver-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryProviderVersionTagBinding -ProviderVersionId "provver-123"
#>
function Get-TfcRegistryProviderVersionTagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProviderVersionId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/registry-provider-versions/$ProviderVersionId/tag-bindings" -AllPages:$AllPages
}
