<#
.SYNOPSIS
    Lists the tags of a module version
.DESCRIPTION
    Retrieves the tags of a module version in the registry of an organization.
.PARAMETER ModuleVersionId
    The ID of the module version (format: modver-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryModuleVersionTagBinding -ModuleVersionId "modver-123"
#>
function Get-TfcRegistryModuleVersionTagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ModuleVersionId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/registry-module-versions/$ModuleVersionId/tag-bindings" -AllPages:$AllPages
}
