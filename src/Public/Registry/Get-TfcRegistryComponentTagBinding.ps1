<#
.SYNOPSIS
    Lists the tags of a Stack component configuration
.DESCRIPTION
    Retrieves the tags of a Stack component configuration in the registry of an organization.
.PARAMETER ComponentId
    The ID of the component configuration (format: comp-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryComponentTagBinding -ComponentId "comp-123"
#>
function Get-TfcRegistryComponentTagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/registry-components/$ComponentId/tag-bindings" -AllPages:$AllPages
}
