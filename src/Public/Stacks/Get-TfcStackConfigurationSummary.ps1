<#
.SYNOPSIS
    Lists the configurations of a Stack with the state of their deployments
.DESCRIPTION
    Retrieves for each configuration of a Stack how many deployment groups and deployment runs have which status.
.PARAMETER StackId
    The ID of the Stack (format: st-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcStackConfigurationSummary -StackId "st-123" -AllPages
#>
function Get-TfcStackConfigurationSummary {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/stacks/$StackId/stack-configuration-summaries" -AllPages:$AllPages
}
