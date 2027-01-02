<#
.SYNOPSIS
    Checks whether a module name is free
.DESCRIPTION
    Returns $true when an organization has no private module with this name and provider yet.
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The name of the module
.PARAMETER Provider
    The provider of the module, for example aws
.EXAMPLE
    Test-TfcRegistryModuleName -Organization "my-org" -Name "vpc" -Provider "aws"
#>
function Test-TfcRegistryModuleName {
    [OutputType([bool])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Provider
    )

    $query = ConvertTo-FilterQuery ([ordered]@{ name = $Name; provider = $Provider })
    return [bool](Invoke-TfcApi -Uri "/organizations/$Organization/registry-modules/validation$query").data.attributes.valid
}
