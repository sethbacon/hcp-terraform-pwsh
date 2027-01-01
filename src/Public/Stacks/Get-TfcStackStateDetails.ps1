<#
.SYNOPSIS
    Gets one state of a Stack
.DESCRIPTION
    Retrieves the deployment, the status and the components of a Stack state.
.PARAMETER StackStateId
    The ID of the Stack state (format: sts-xxxxx)
.EXAMPLE
    Get-TfcStackStateDetails -StackStateId "sts-123"
#>
function Get-TfcStackStateDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackStateId
    )

    return Invoke-TfcApi -Uri "/stack-states/$StackStateId"
}
