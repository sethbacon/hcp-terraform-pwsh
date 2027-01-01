<#
.SYNOPSIS
    Gets an artifact produced by a stack deployment step
.DESCRIPTION
    Retrieves an artifact emitted by a deployment step
.PARAMETER StackDeploymentStepId
    The deployment step ID
.PARAMETER Name
    The artifact: 'plan-description', 'plan-debug-log', 'apply-description' or 'apply-debug-log'
.EXAMPLE
    Get-TfcStackDeploymentStepArtifact -StackDeploymentStepId "sds-abc123" -Name plan-description
.OUTPUTS
    PSCustomObject representing the step artifact
#>
function Get-TfcStackDeploymentStepArtifact {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackDeploymentStepId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('plan-description', 'plan-debug-log', 'apply-description', 'apply-debug-log')]
        [string]$Name
    )

    Write-Verbose "Getting artifact '$Name' of deployment step: $StackDeploymentStepId"
    return Invoke-TfcApi -Uri "/stack-deployment-steps/$StackDeploymentStepId/artifacts?name=$Name"
}
