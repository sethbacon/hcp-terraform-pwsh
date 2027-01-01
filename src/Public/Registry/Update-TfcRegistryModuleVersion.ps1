<#
.SYNOPSIS
    Deprecates or revokes a version of a private module
.DESCRIPTION
    Changes the state of a module version:
    - Deprecated: everybody who uses the version gets a warning.
    - Undeprecated: takes the deprecation back.
    - Revoked: nobody new can use the version. It must be deprecated first.
    - Unrevoked: takes the revocation back, the version is deprecated again.
    The plan of the organization must include these states.
.PARAMETER OrganizationName
    The organization name
.PARAMETER Name
    The name of the module
.PARAMETER Provider
    The provider of the module, for example aws
.PARAMETER Version
    The version of the module
.PARAMETER Status
    The new state: Deprecated, Undeprecated, Revoked or Unrevoked
.PARAMETER Reason
    The text that the users of the version see
.PARAMETER Link
    A page with more information
.EXAMPLE
    Update-TfcRegistryModuleVersion -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" -Status "Deprecated" -Reason "Use version 2" -Link "https://example.com/upgrade"
.EXAMPLE
    Update-TfcRegistryModuleVersion -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" -Status "Undeprecated"
#>
function Update-TfcRegistryModuleVersion {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Provider,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Deprecated', 'Undeprecated', 'Revoked', 'Unrevoked')]
        [string]$Status,

        [Parameter(Mandatory = $false)]
        [string]$Reason,

        [Parameter(Mandatory = $false)]
        [string]$Link
    )

    # The names differ between the two: deprecated-status and reason, status and message.
    $section, $statusKey, $reasonKey = if ($Status -like '*deprecated') { 'deprecation', 'deprecated-status', 'reason' } else { 'revocation', 'status', 'message' }
    $change = @{ $statusKey = $Status }
    if ($PSBoundParameters.ContainsKey('Reason')) { $change[$reasonKey] = $Reason }
    if ($PSBoundParameters.ContainsKey('Link')) { $change.link = $Link }
    $body = @{ data = @{ type = 'module-versions'; attributes = @{ $section = $change } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Module: $OrganizationName/$Name/$Provider $Version", "Set status: $Status")) {
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/registry-modules/private/$OrganizationName/$Name/$Provider/$Version" -Method PATCH -Body $body
    }
}
