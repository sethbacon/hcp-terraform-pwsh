<#
.SYNOPSIS
    Lists the deployment groups of a Stack configuration with the state of their runs
.DESCRIPTION
    Retrieves for each deployment group of a Stack configuration how many deployment runs have which status.
.PARAMETER StackConfigurationId
    The ID of the Stack configuration (format: stc-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcStackDeploymentGroupSummary -StackConfigurationId "stc-123"
#>
function Get-TfcStackDeploymentGroupSummary {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackConfigurationId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/stack-configurations/$StackConfigurationId/stack-deployment-group-summaries" -AllPages:$AllPages
}
