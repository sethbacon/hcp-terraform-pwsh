<#
.SYNOPSIS
    Cancels a Stack deployment group
.DESCRIPTION
    Cancels all runs of a deployment group that are not finished.
.PARAMETER StackDeploymentGroupId
    The ID of the deployment group (format: sdg-xxxxx)
.EXAMPLE
    Stop-TfcStackDeploymentGroup -StackDeploymentGroupId "sdg-123"
#>
function Stop-TfcStackDeploymentGroup {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackDeploymentGroupId
    )

    if ($PSCmdlet.ShouldProcess("Deployment group: $StackDeploymentGroupId", "Cancel deployment group")) {
        Invoke-TfcApi -Uri "/stack-deployment-groups/$StackDeploymentGroupId/cancel" -Method POST | Out-Null
        return $true
    }
}
