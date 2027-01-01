<#
.SYNOPSIS
    Overrides a failed task stage
.DESCRIPTION
    Lets a run go on whose task stage waits for an override, such as after a failed policy that may be overridden. The status of
    the stage is then awaiting_override.
.PARAMETER TaskStageId
    The ID of the task stage (format: ts-xxxxx)
.EXAMPLE
    Set-TfcRunTaskStageOverride -TaskStageId "ts-123"
#>
function Set-TfcRunTaskStageOverride {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TaskStageId
    )

    if ($PSCmdlet.ShouldProcess("Task Stage: $TaskStageId", "Override")) {
        return Invoke-TfcApi -Uri "/task-stages/$TaskStageId/actions/override" -Method POST
    }
}
