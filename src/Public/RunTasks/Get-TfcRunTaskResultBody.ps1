<#
.SYNOPSIS
    Gets the data of a run task of HCP Terraform
.DESCRIPTION
    Retrieves the data of a result from a run task that runs in HCP Terraform itself. Results of other services have none, and the answer
    is 404.
.PARAMETER TaskResultId
    The ID of the run task result (format: taskrs-xxxxx)
.EXAMPLE
    Get-TfcRunTaskResultBody -TaskResultId "taskrs-123"
#>
function Get-TfcRunTaskResultBody {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TaskResultId
    )

    return Invoke-TfcApi -Uri "/task-results/$TaskResultId/body"
}
