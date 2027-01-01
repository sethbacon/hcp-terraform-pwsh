<#
.SYNOPSIS
    Gets one platform of a provider version
.DESCRIPTION
    Retrieves the file name, the checksum and the upload state of one platform of a private provider version.
.PARAMETER OrganizationName
    The organization name
.PARAMETER Name
    The name of the provider
.PARAMETER Version
    The version of the provider
.PARAMETER Os
    The operating system, for example linux
.PARAMETER Arch
    The architecture, for example amd64
.EXAMPLE
    Get-TfcRegistryProviderPlatformDetails -OrganizationName "my-org" -Name "internal" -Version "1.0.0" -Os "linux" -Arch "amd64"
#>
function Get-TfcRegistryProviderPlatformDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [string]$Os,

        [Parameter(Mandatory = $true)]
        [string]$Arch
    )

    return Invoke-TfcApi -Uri "/organizations/$OrganizationName/registry-providers/private/$OrganizationName/$Name/versions/$Version/platforms/$Os/$Arch"
}
