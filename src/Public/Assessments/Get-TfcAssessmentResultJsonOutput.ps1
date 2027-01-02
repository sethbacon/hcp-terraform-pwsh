<#
.SYNOPSIS
    Gets JSON output of an assessment result
.DESCRIPTION
    Retrieves the JSON output for a specific assessment result
.PARAMETER AssessmentResultId
    The assessment result ID
.PARAMETER Sanitized
    Get the plan without sensitive values. Only for organizations that encrypt their data with their own key (HYOK)
.EXAMPLE
    Get-TfcAssessmentResultJsonOutput -AssessmentResultId "asmtresult-abc123"
.OUTPUTS
    PSCustomObject representing the assessment result JSON output
#>
function Get-TfcAssessmentResultJsonOutput {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$AssessmentResultId,

        [Parameter(Mandatory = $false)]
        [switch]$Sanitized
    )

    Write-Verbose "Getting assessment result JSON output: $AssessmentResultId"
    return Invoke-TfcApi -Uri "/assessment-results/$AssessmentResultId/$(if ($Sanitized) { 'sanitized-plan' } else { 'json-output' })"
}
