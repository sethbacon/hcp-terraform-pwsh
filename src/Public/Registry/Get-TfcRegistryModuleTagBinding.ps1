<#
.SYNOPSIS
    Lists the tags of a module
.DESCRIPTION
    Retrieves the tags of a module in the registry of an organization.
.PARAMETER ModuleId
    The ID of the module (format: mod-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryModuleTagBinding -ModuleId "mod-123"
#>
function Get-TfcRegistryModuleTagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ModuleId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/registry-modules/$ModuleId/tag-bindings" -AllPages:$AllPages
}
