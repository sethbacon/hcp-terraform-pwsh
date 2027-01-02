<#
.SYNOPSIS
    Lists the published outputs of a Stack configuration
.DESCRIPTION
    Retrieves the outputs that a configuration of a Stack publishes for other Stacks.
    There are none before the configuration is deployed.
.PARAMETER StackConfigurationId
    The ID of the configuration (format: stc-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcStackPublishedOutput -StackConfigurationId "stc-123"
#>
function Get-TfcStackPublishedOutput {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackConfigurationId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/stack-configurations/$StackConfigurationId/stack-published-outputs" -AllPages:$AllPages
}
