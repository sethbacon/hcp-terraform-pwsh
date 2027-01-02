<#
.SYNOPSIS
    Gets the cleanup of a module test run
.DESCRIPTION
    Retrieves one attempt to delete the resources that a test run of a private module left behind, with its status.
.PARAMETER Organization
    The organization name
.PARAMETER ModuleName
    The module name
.PARAMETER ProviderName
    The provider name
.PARAMETER TestRunId
    The ID of the test run
.PARAMETER CleanupId
    The ID of the cleanup
.EXAMPLE
    Get-TfcRegistryModuleTestRunCleanup -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -TestRunId "modtestrun-abc123" -CleanupId "abc123"
#>
function Get-TfcRegistryModuleTestRunCleanup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$ModuleName,

        [Parameter(Mandatory = $true)]
        [string]$ProviderName,

        [Parameter(Mandatory = $true)]
        [string]$TestRunId,

        [Parameter(Mandatory = $true)]
        [string]$CleanupId
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/tests/registry-modules/private/$Organization/$ModuleName/$ProviderName/test-runs/$TestRunId/cleanups/$CleanupId"
}
