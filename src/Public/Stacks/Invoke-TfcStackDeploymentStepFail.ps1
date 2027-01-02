<#
.SYNOPSIS
    Makes a deployment step of a Stack fail
.DESCRIPTION
    Marks a step of a Stack deployment as failed, for example when it hangs.
.PARAMETER StackDeploymentStepId
    The ID of the deployment step (format: sds-xxxxx)
.PARAMETER Reason
    Why the step fails
.EXAMPLE
    Invoke-TfcStackDeploymentStepFail -StackDeploymentStepId "sds-123" -Reason "The apply hangs"
#>
function Invoke-TfcStackDeploymentStepFail {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackDeploymentStepId,

        [Parameter(Mandatory = $false)]
        [string]$Reason
    )

    $request = @{}
    if ($Reason) { $request['Body'] = @{ reason = $Reason } | ConvertTo-Json }

    if ($PSCmdlet.ShouldProcess("Deployment step: $StackDeploymentStepId", "Fail")) {
        return Invoke-TfcApi -Uri "/stack-deployment-steps/$StackDeploymentStepId/fail" -Method POST @request
    }
}
