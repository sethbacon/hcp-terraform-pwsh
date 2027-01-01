<#
.SYNOPSIS
    Gets the content of a Stack state
.DESCRIPTION
    Retrieves the outputs, the components and the resources of a Stack state. Returns nothing as long as the state has no content.
.PARAMETER StackStateId
    The ID of the Stack state (format: sts-xxxxx)
.EXAMPLE
    Get-TfcStackStateDescription -StackStateId "sts-123"
#>
function Get-TfcStackStateDescription {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackStateId
    )

    return Invoke-TfcApi -Uri "/stack-states/$StackStateId/description"
}
