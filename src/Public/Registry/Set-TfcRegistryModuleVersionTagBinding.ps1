<#
.SYNOPSIS
    Replaces the tags of a module version
.DESCRIPTION
    Replaces all tags of a module version in the registry of an organization. Tags that are not in the list are removed.
    The keys must be reserved tag keys for the registry, and the plan of the organization must include tags for versions.
.PARAMETER OrganizationName
    The organization name
.PARAMETER Name
    The name of the module
.PARAMETER Provider
    The provider of the module, for example aws
.PARAMETER Version
    The version of the module
.PARAMETER RegistryName
    The registry: 'private', or 'public' for a public module that the organization has added
.PARAMETER Namespace
    The namespace of a public module. A private module has the name of the organization, which is the default
.PARAMETER TagBindings
    The tags, each a hashtable with a key and optionally a value. An empty list removes all tags
.EXAMPLE
    Set-TfcRegistryModuleVersionTagBinding -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" -TagBindings @{ key = "environment"; value = "production" }
.EXAMPLE
    # Removes all tags
    Set-TfcRegistryModuleVersionTagBinding -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" -TagBindings @()
#>
function Set-TfcRegistryModuleVersionTagBinding {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Provider,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $false)]
        [ValidateSet('private', 'public')]
        [string]$RegistryName = 'private',

        [Parameter(Mandatory = $false)]
        [string]$Namespace = $OrganizationName,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [hashtable[]]$TagBindings
    )

    $body = @{ data = @{ type = 'registry-module-versions'; relationships = @{ 'tag-bindings' = @{ data = @(ConvertTo-TagBinding $TagBindings) } } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Module: $Namespace/$Name/$Provider $Version", "Replace all tag bindings")) {
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/registry-modules/$RegistryName/$Namespace/$Name/$Provider/$Version" -Method PATCH -Body $body
    }
}
