<#
.SYNOPSIS
    Replaces the tags of a version of a Stack component configuration
.DESCRIPTION
    Replaces all tags of a version of a Stack component configuration in the registry of an organization. Tags that are not in the list are removed.
    The keys must be reserved tag keys for the registry, and the plan of the organization must include tags for versions.
.PARAMETER ComponentId
    The ID of the component configuration (format: comp-xxxxx)
.PARAMETER Version
    The version of the component configuration
.PARAMETER TagBindings
    The tags, each a hashtable with a key and optionally a value. An empty list removes all tags
.EXAMPLE
    Set-TfcRegistryComponentVersionTagBinding -ComponentId "comp-123" -Version "1.0.0" -TagBindings @{ key = "environment"; value = "production" }
.EXAMPLE
    # Removes all tags
    Set-TfcRegistryComponentVersionTagBinding -ComponentId "comp-123" -Version "1.0.0" -TagBindings @()
#>
function Set-TfcRegistryComponentVersionTagBinding {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentId,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [hashtable[]]$TagBindings
    )

    $body = @{ data = @{ type = 'registry-component-versions'; relationships = @{ 'tag-bindings' = @{ data = @(ConvertTo-TagBinding $TagBindings) } } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Component configuration: $ComponentId $Version", "Replace all tag bindings")) {
        return Invoke-TfcApi -Uri "/registry-components/$ComponentId/versions/$Version" -Method PATCH -Body $body
    }
}
