<#
.SYNOPSIS
    Gets details for a stack deployment step
.DESCRIPTION
    Retrieves a single deployment step by ID
.PARAMETER StackDeploymentStepId
    The deployment step ID
.PARAMETER Include
    Optional related data: stack_operation, stack_operation.policy_evaluation, stack_approval, stack_approval.user or
    stack_state. The policy evaluation has the ID that Get-TfcStackPolicyEvaluation needs
.EXAMPLE
    Get-TfcStackDeploymentStepDetails -StackDeploymentStepId "sds-abc123"
.EXAMPLE
    Get-TfcStackDeploymentStepDetails -StackDeploymentStepId "sds-abc123" -Include "stack_operation.policy_evaluation"
.OUTPUTS
    PSCustomObject representing the deployment step
#>
function Get-TfcStackDeploymentStepDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackDeploymentStepId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('stack_operation', 'stack_operation.policy_evaluation', 'stack_approval', 'stack_approval.user', 'stack_state')]
        [string[]]$Include
    )

    Write-Verbose "Getting deployment step details: $StackDeploymentStepId"
    $uri = "/stack-deployment-steps/$StackDeploymentStepId"
    if ($Include) { $uri += "?include=$($Include -join ',')" }
    return Invoke-TfcApi -Uri $uri
}
