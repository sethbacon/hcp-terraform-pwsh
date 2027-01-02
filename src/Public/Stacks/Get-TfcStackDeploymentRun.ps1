<#
.SYNOPSIS
    Lists the deployment runs of a Stack
.DESCRIPTION
    Retrieves the runs of a deployment group (-StackDeploymentGroupId), of a Stack configuration
    (-StackConfigurationId) or of one deployment of a Stack (-StackId and -DeploymentName).
.PARAMETER StackDeploymentGroupId
    The deployment group ID
.PARAMETER StackId
    The stack ID (use with -DeploymentName)
.PARAMETER DeploymentName
    The deployment name (use with -StackId)
.PARAMETER StackConfigurationId
    The ID of the Stack configuration (format: stc-xxxxx)
.PARAMETER Status
    Only list runs with one of these statuses. Running and pending also match the more detailed statuses, such as
    deploying and acquiring-lock
.PARAMETER LatestOnly
    Only list the latest run of each deployment of the group
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Search
    Only list runs with this text in the name of their deployment, or of their deployment group with -StackConfigurationId
.PARAMETER Sort
    The order of the list: deployment, or deployment-group-name with -StackConfigurationId, or status-priority with -StackDeploymentGroupId.
    A minus in front reverses the order
.EXAMPLE
    Get-TfcStackDeploymentRun -StackDeploymentGroupId "sdg-abc123"
.EXAMPLE
    Get-TfcStackDeploymentRun -StackConfigurationId "stc-abc123" -Status "failed", "pending-operator" -AllPages
.EXAMPLE
    Get-TfcStackDeploymentRun -StackId "stack-abc123" -DeploymentName "production"
.OUTPUTS
    PSCustomObject representing the deployment runs
#>
function Get-TfcStackDeploymentRun {
    [CmdletBinding(DefaultParameterSetName = 'ByGroup')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'ByGroup')]
        [string]$StackDeploymentGroupId,

        [Parameter(Mandatory = $true, ParameterSetName = 'ByDeployment')]
        [string]$StackId,

        [Parameter(Mandatory = $true, ParameterSetName = 'ByDeployment')]
        [string]$DeploymentName,

        [Parameter(Mandatory = $true, ParameterSetName = 'ByConfiguration')]
        [string]$StackConfigurationId,

        [Parameter(Mandatory = $false, ParameterSetName = 'ByGroup')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ByConfiguration')]
        [ValidateSet('pending', 'running', 'pending-operator', 'succeeded', 'failed', 'abandoned')]
        [string[]]$Status,

        [Parameter(Mandatory = $false, ParameterSetName = 'ByGroup')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ByConfiguration')]
        [switch]$LatestOnly,

        [Parameter(Mandatory = $false, ParameterSetName = 'ByGroup')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ByConfiguration')]
        [string]$Search,

        [Parameter(Mandatory = $false, ParameterSetName = 'ByGroup')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ByConfiguration')]
        [ValidateSet('deployment', '-deployment', 'deployment-group-name', '-deployment-group-name', 'status-priority', '-status-priority')]
        [string]$Sort,

        [switch]$AllPages
    )

    $uri = switch ($PSCmdlet.ParameterSetName) {
        'ByGroup' { "/stack-deployment-groups/$StackDeploymentGroupId/stack-deployment-runs" }
        'ByDeployment' { "/stacks/$StackId/stack-deployments/$DeploymentName/stack-deployment-runs" }
        'ByConfiguration' { "/stack-configurations/$StackConfigurationId/stack-deployment-runs" }
    }

    $filters = @()
    if ($Status) { $filters += "filter[status]=$($Status -join ',')" }
    if ($LatestOnly) { $filters += 'filter[latest_only]=true' }
    if ($Search) { $filters += "q=$([uri]::EscapeDataString($Search))" }
    if ($Sort) { $filters += "sort=$Sort" }
    if ($filters) { $uri += '?' + ($filters -join '&') }

    Write-Verbose "Listing deployment runs: $uri"
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
