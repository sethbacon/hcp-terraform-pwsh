<#
.SYNOPSIS
    Replaces the tags of a Stack component configuration
.DESCRIPTION
    Replaces all tags of a Stack component configuration in the registry of an organization. Tags that are not in the list are removed.
    Add-TfcRegistryTagBinding adds tags and keeps the others.
.PARAMETER ComponentId
    The ID of the component configuration (format: comp-xxxxx)
.PARAMETER TagBindings
    The tags, each a hashtable with a key and optionally a value. An empty list removes all tags
.EXAMPLE
    Set-TfcRegistryComponentTagBinding -ComponentId "comp-123" -TagBindings @{ key = "environment"; value = "production" }
.EXAMPLE
    # Removes all tags
    Set-TfcRegistryComponentTagBinding -ComponentId "comp-123" -TagBindings @()
#>
function Set-TfcRegistryComponentTagBinding {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentId,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [hashtable[]]$TagBindings
    )

    $body = @{ data = @{ type = 'registry-components'; relationships = @{ 'tag-bindings' = @{ data = @(ConvertTo-TagBinding $TagBindings) } } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Component configuration: $ComponentId", "Replace all tag bindings")) {
        return Invoke-TfcApi -Uri "/registry-components/$ComponentId" -Method PATCH -Body $body
    }
}
