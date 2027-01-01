<#
.SYNOPSIS
    Replaces the tags of a provider
.DESCRIPTION
    Replaces all tags of a provider in the registry of an organization. Tags that are not in the list are removed.
    Add-TfcRegistryTagBinding adds tags and keeps the others.
.PARAMETER OrganizationName
    The organization name
.PARAMETER Name
    The name of the provider
.PARAMETER RegistryName
    The registry: 'private', or 'public' for a public provider that the organization has added
.PARAMETER Namespace
    The namespace of a public provider. A private provider has the name of the organization, which is the default
.PARAMETER TagBindings
    The tags, each a hashtable with a key and optionally a value. An empty list removes all tags
.EXAMPLE
    Set-TfcRegistryProviderTagBinding -OrganizationName "my-org" -Name "internal" -TagBindings @{ key = "environment"; value = "production" }
.EXAMPLE
    # Removes all tags
    Set-TfcRegistryProviderTagBinding -OrganizationName "my-org" -Name "internal" -TagBindings @()
#>
function Set-TfcRegistryProviderTagBinding {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [ValidateSet('private', 'public')]
        [string]$RegistryName = 'private',

        [Parameter(Mandatory = $false)]
        [string]$Namespace = $OrganizationName,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [hashtable[]]$TagBindings
    )

    $body = @{ data = @{ type = 'registry-providers'; relationships = @{ 'tag-bindings' = @{ data = @(ConvertTo-TagBinding $TagBindings) } } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Provider: $Namespace/$Name", "Replace all tag bindings")) {
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/registry-providers/$RegistryName/$Namespace/$Name" -Method PATCH -Body $body
    }
}
