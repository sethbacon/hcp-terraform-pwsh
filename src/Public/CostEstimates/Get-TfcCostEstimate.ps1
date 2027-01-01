<#
.SYNOPSIS
    Gets a cost estimate
.DESCRIPTION
    Retrieves the cost estimate of a Terraform run, or a cost estimate by its ID
.PARAMETER RunId
    The run ID
.PARAMETER CostEstimateId
    The ID of the cost estimate (format: ce-xxxxx)
.EXAMPLE
    Get-TfcCostEstimate -RunId "run-abc123"
.EXAMPLE
    Get-TfcCostEstimate -CostEstimateId "ce-abc123"
.OUTPUTS
    PSCustomObject representing the cost estimate
#>
function Get-TfcCostEstimate {
    [CmdletBinding(DefaultParameterSetName = 'Run')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Run')]
        [string]$RunId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$CostEstimateId
    )

    if ($CostEstimateId) {
        Write-Verbose "Getting cost estimate: $CostEstimateId"
        return Invoke-TfcApi -Uri "/cost-estimates/$CostEstimateId"
    }

    Write-Verbose "Getting cost estimate for run: $RunId"
    $run = Invoke-TfcApi -Uri "/runs/$RunId"

    if ($run.data.relationships.'cost-estimate'.data) {
        $costEstimateId = $run.data.relationships.'cost-estimate'.data.id
        return Invoke-TfcApi -Uri "/cost-estimates/$costEstimateId"
    }
    else {
        throw "No cost estimate available for run $RunId"
    }
}
