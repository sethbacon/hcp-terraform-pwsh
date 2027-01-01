<#
.SYNOPSIS
    Gets one Stack component configuration
.DESCRIPTION
    Retrieves the status of a component configuration, its versions and its repository.
.PARAMETER ComponentId
    The ID of the component configuration (format: comp-xxxxx)
.EXAMPLE
    Get-TfcRegistryComponentDetails -ComponentId "comp-123"
#>
function Get-TfcRegistryComponentDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentId
    )

    return Invoke-TfcApi -Uri "/registry-components/$ComponentId"
}
