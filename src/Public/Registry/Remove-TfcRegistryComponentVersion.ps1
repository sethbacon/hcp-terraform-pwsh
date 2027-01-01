<#
.SYNOPSIS
    Deletes a version of a Stack component configuration
.DESCRIPTION
    Deletes one version of a component configuration. The others stay.
.PARAMETER ComponentId
    The ID of the component configuration (format: comp-xxxxx)
.PARAMETER Version
    The version of the component configuration
.EXAMPLE
    Remove-TfcRegistryComponentVersion -ComponentId "comp-123" -Version "1.0.0"
#>
function Remove-TfcRegistryComponentVersion {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentId,

        [Parameter(Mandatory = $true)]
        [string]$Version
    )

    if ($PSCmdlet.ShouldProcess("Component configuration: $ComponentId", "Delete version: $Version")) {
        Invoke-TfcApi -Uri "/registry-components/$ComponentId/versions/$Version" -Method DELETE | Out-Null
        return $true
    }
}
