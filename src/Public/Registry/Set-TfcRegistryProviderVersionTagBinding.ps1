<#
.SYNOPSIS
    Replaces the tags of a provider version
.DESCRIPTION
    Replaces all tags of a provider version in the registry of an organization. Tags that are not in the list are removed.
    The keys must be reserved tag keys for the registry, and the plan of the organization must include tags for versions.
.PARAMETER OrganizationName
    The organization name
.PARAMETER Name
    The name of the provider
.PARAMETER Version
    The version of the provider
.PARAMETER RegistryName
    The registry: 'private', or 'public' for a public provider that the organization has added
.PARAMETER Namespace
    The namespace of a public provider. A private provider has the name of the organization, which is the default
.PARAMETER TagBindings
    The tags, each a hashtable with a key and optionally a value. An empty list removes all tags
.EXAMPLE
    Set-TfcRegistryProviderVersionTagBinding -OrganizationName "my-org" -Name "internal" -Version "1.0.0" -TagBindings @{ key = "environment"; value = "production" }
.EXAMPLE
    # Removes all tags
    Set-TfcRegistryProviderVersionTagBinding -OrganizationName "my-org" -Name "internal" -Version "1.0.0" -TagBindings @()
#>
function Set-TfcRegistryProviderVersionTagBinding {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$Name,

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

    $body = @{ data = @{ type = 'registry-provider-versions'; relationships = @{ 'tag-bindings' = @{ data = @(ConvertTo-TagBinding $TagBindings) } } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Provider: $Namespace/$Name $Version", "Replace all tag bindings")) {
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/registry-providers/$RegistryName/$Namespace/$Name/versions/$Version" -Method PATCH -Body $body
    }
}
