<#
.SYNOPSIS
    Removes a registry module
.DESCRIPTION
    Deletes a registry module from Terraform Cloud
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The module name
.PARAMETER Provider
    The provider name
.PARAMETER Namespace
    The namespace of a public module that New-TfcRegistryModule added. It only disappears from the registry of the organization
.PARAMETER Force
    Skip confirmation prompt
.EXAMPLE
    Remove-TfcRegistryModule -Organization "my-org" -Name "vpc" -Provider "aws"
.OUTPUTS
    None
#>
function Remove-TfcRegistryModule {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Provider,

        [Parameter(Mandatory = $false)]
        [string]$Namespace,

        [Parameter(Mandatory = $false)]
        [switch]$Force
    )

    # The API finds a public module only without its provider, and then removes it for all providers.
    $moduleId = if ($Namespace) { "public/$Namespace/$Name" } else { "private/$Organization/$Name/$Provider" }

    if (($Force -and -not $WhatIfPreference) -or $PSCmdlet.ShouldProcess("Registry Module '$moduleId'", "Delete")) {
        Write-Verbose "Deleting registry module: $moduleId"
        Invoke-TfcApi -Uri "/organizations/$Organization/registry-modules/$moduleId" -Method DELETE
        Write-Output "Registry module '$moduleId' has been deleted"
    }
}
