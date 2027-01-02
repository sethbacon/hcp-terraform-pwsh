<#
.SYNOPSIS
    Gets the latest outputs of a Stack
.DESCRIPTION
    Retrieves a summary of the latest outputs of all deployments of a Stack. The answer is 404 as long as the Stack has no outputs.
.PARAMETER StackId
    The ID of the Stack (format: st-xxxxx)
.EXAMPLE
    Get-TfcStackOutputSummary -StackId "st-123"
#>
function Get-TfcStackOutputSummary {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackId
    )

    return Invoke-TfcApi -Uri "/stacks/$StackId/latest-output-summary"
}
