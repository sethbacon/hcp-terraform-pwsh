<#
.SYNOPSIS
    Lists the versions of a Stack component configuration
.DESCRIPTION
    Retrieves the published versions of a component configuration.
.PARAMETER ComponentId
    The ID of the component configuration (format: comp-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryComponentVersion -ComponentId "comp-123"
#>
function Get-TfcRegistryComponentVersion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/registry-components/$ComponentId/versions" -AllPages:$AllPages
}
