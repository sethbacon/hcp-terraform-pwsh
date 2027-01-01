<#
.SYNOPSIS
    Starts a Stack deployment group
.DESCRIPTION
    Starts to plan all runs of a deployment group that does not plan on its own, because its eager plan is off.
.PARAMETER StackDeploymentGroupId
    The ID of the deployment group (format: sdg-xxxxx)
.EXAMPLE
    Start-TfcStackDeploymentGroup -StackDeploymentGroupId "sdg-123"
#>
function Start-TfcStackDeploymentGroup {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackDeploymentGroupId
    )

    if ($PSCmdlet.ShouldProcess("Deployment group: $StackDeploymentGroupId", "Start deployment group")) {
        Invoke-TfcApi -Uri "/stack-deployment-groups/$StackDeploymentGroupId/start" -Method POST | Out-Null
        return $true
    }
}
