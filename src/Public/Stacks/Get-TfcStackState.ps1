<#
.SYNOPSIS
    Lists the states of a Stack
.DESCRIPTION
    Retrieves the states of all deployments of a Stack, with their components.
.PARAMETER StackId
    The ID of the Stack (format: st-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcStackState -StackId "st-123" -AllPages
#>
function Get-TfcStackState {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/stacks/$StackId/stack-states" -AllPages:$AllPages
}
