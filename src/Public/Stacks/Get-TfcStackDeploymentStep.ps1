<#
.SYNOPSIS
    Lists deployment steps for a deployment run
.DESCRIPTION
    Retrieves the individual steps that make up a stack deployment run
.PARAMETER StackDeploymentRunId
    The deployment run ID
.PARAMETER Include
    Optional related data: stack_operation, stack_operation.policy_evaluation, stack_approval, stack_approval.user or
    stack_state. The policy evaluation has the ID that Get-TfcStackPolicyEvaluation needs
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcStackDeploymentStep -StackDeploymentRunId "sdr-abc123"
.EXAMPLE
    Get-TfcStackDeploymentStep -StackDeploymentRunId "sdr-abc123" -Include "stack_operation.policy_evaluation"
.OUTPUTS
    PSCustomObject representing the deployment steps
#>
function Get-TfcStackDeploymentStep {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackDeploymentRunId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('stack_operation', 'stack_operation.policy_evaluation', 'stack_approval', 'stack_approval.user', 'stack_state')]
        [string[]]$Include,

        [Parameter(Mandatory = $false)]
        [ValidateSet('order', '-order')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Listing deployment steps for run: $StackDeploymentRunId"
    $uri = "/stack-deployment-runs/$StackDeploymentRunId/stack-deployment-steps"
    $uri += ConvertTo-FilterQuery ([ordered]@{ include = $Include; sort = $Sort })
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
