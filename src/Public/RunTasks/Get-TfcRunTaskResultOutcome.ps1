<#
.SYNOPSIS
    Gets the findings of a run task
.DESCRIPTION
    Retrieves the outcomes that a service sent with its run task result, each with a description, tags and a link.
    When body-uploaded is true, the outcome also has a text in Markdown.
.PARAMETER TaskResultId
    The ID of the run task result (format: taskrs-xxxxx), to list all its outcomes
.PARAMETER OutcomeId
    The ID of one outcome (format: taskrso-xxxxx)
.PARAMETER Body
    Get the text of the outcome in place of its description, tags and link
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRunTaskResultOutcome -TaskResultId "taskrs-123"
.EXAMPLE
    Get-TfcRunTaskResultOutcome -OutcomeId "taskrso-123" -Body
#>
function Get-TfcRunTaskResultOutcome {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
        [string]$TaskResultId,

        [Parameter(Mandatory = $true, ParameterSetName = 'One')]
        [string]$OutcomeId,

        [Parameter(Mandatory = $false, ParameterSetName = 'One')]
        [switch]$Body,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllPages
    )

    if ($OutcomeId) { return Invoke-TfcApi -Uri "/task-result-outcomes/$OutcomeId$(if ($Body) { '/body' })" }
    return Invoke-TfcApi -Uri "/task-results/$TaskResultId/outcomes" -AllPages:$AllPages
}
