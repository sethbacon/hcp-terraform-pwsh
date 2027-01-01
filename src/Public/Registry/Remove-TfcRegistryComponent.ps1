<#
.SYNOPSIS
    Deletes a Stack component configuration
.DESCRIPTION
    Deletes a component configuration with all its versions from the registry.
.PARAMETER ComponentId
    The ID of the component configuration (format: comp-xxxxx)
.EXAMPLE
    Remove-TfcRegistryComponent -ComponentId "comp-123"
#>
function Remove-TfcRegistryComponent {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentId
    )

    if ($PSCmdlet.ShouldProcess("Component configuration: $ComponentId", "Delete with all versions")) {
        Invoke-TfcApi -Uri "/registry-components/$ComponentId" -Method DELETE | Out-Null
        return $true
    }
}
