<#
.SYNOPSIS
    Gets the details of a module version
.DESCRIPTION
    Retrieves the readme, the inputs, outputs, resources and dependencies of a private module, and whether the version is deprecated.
    Without -Version, it is the latest one.
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The name of the module
.PARAMETER Provider
    The provider of the module, for example aws
.PARAMETER Version
    The version, for example 1.2.0
.EXAMPLE
    Get-TfcRegistryModuleVersionDetails -Organization "my-org" -Name "vpc" -Provider "aws" -Version "1.2.0"
.EXAMPLE
    (Get-TfcRegistryModuleVersionDetails -Organization "my-org" -Name "vpc" -Provider "aws").root.inputs
#>
function Get-TfcRegistryModuleVersionDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Provider,

        [Parameter(Mandatory = $false)]
        [string]$Version
    )

    Initialize-TfcConnection
    $baseUrl = $script:TfcApiBaseUri -replace '/api/v2$'
    $module = "$Organization/$Name/$Provider$(if ($Version) { "/$Version" })"
    return Invoke-TfcApi -Uri "$baseUrl/api/registry/v1/modules/$module"
}
