<#
.SYNOPSIS
    Lists deployment groups for a stack configuration
.DESCRIPTION
    Retrieves the deployment groups associated with a stack configuration. A
    deployment group ties one or more deployments together for coordinated execution.
.PARAMETER StackConfigurationId
    The stack configuration ID
.PARAMETER Name
    Optional deployment group name to retrieve a specific group by name
.PARAMETER Status
    Only list groups with one of these states, such as pending, deploying, succeeded, failed or abandoned
.PARAMETER Search
    Only list groups with this text in their name
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcStackDeploymentGroup -StackConfigurationId "stackcfg-abc123"
.EXAMPLE
    Get-TfcStackDeploymentGroup -StackConfigurationId "stackcfg-abc123" -Name "prod-group"
.OUTPUTS
    PSCustomObject representing the deployment group(s)
#>
function Get-TfcStackDeploymentGroup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackConfigurationId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [ValidateSet('name', '-name', 'status-priority', '-status-priority')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    if ($Name) {
        if ($Status -or $Search -or $Sort) { throw "Status, Search, Sort only work in a list, without Name" }
        Write-Verbose "Getting deployment group '$Name' for stack configuration: $StackConfigurationId"
        return Invoke-TfcApi -Uri "/stack-configurations/$StackConfigurationId/stack-deployment-groups/$Name"
    }

    Write-Verbose "Listing deployment groups for stack configuration: $StackConfigurationId"
    $uri = "/stack-configurations/$StackConfigurationId/stack-deployment-groups" + (ConvertTo-FilterQuery ([ordered]@{
        'filter[status]' = $Status
        'q'              = $Search
        'sort'           = $Sort
    }))
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
