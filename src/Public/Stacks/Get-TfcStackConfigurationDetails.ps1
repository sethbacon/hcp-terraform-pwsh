<#
.SYNOPSIS
    Gets one Stack configuration
.DESCRIPTION
    Retrieves the status of a Stack configuration, its components and deployments.
.PARAMETER StackConfigurationId
    The ID of the Stack configuration (format: stc-xxxxx)
.EXAMPLE
    Get-TfcStackConfigurationDetails -StackConfigurationId "stc-123"
#>
function Get-TfcStackConfigurationDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackConfigurationId
    )

    return Invoke-TfcApi -Uri "/stack-configurations/$StackConfigurationId"
}
