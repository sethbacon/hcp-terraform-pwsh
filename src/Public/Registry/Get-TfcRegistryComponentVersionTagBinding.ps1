<#
.SYNOPSIS
    Lists the tags of a version of a Stack component configuration
.DESCRIPTION
    Retrieves the tags of a version of a Stack component configuration in the registry of an organization.
.PARAMETER ComponentVersionId
    The ID of the version (format: compver-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryComponentVersionTagBinding -ComponentVersionId "compver-123"
#>
function Get-TfcRegistryComponentVersionTagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentVersionId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/registry-component-versions/$ComponentVersionId/tag-bindings" -AllPages:$AllPages
}
