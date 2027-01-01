<#
.SYNOPSIS
    Detaches a run task from an organization or from projects
.DESCRIPTION
    Deletes a run task configuration. The run task itself stays.
.PARAMETER TaskConfigId
    The ID of the run task configuration (format: taskcfg-xxxxx)
.EXAMPLE
    Remove-TfcRunTaskConfig -TaskConfigId "taskcfg-123"
#>
function Remove-TfcRunTaskConfig {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TaskConfigId
    )

    if ($PSCmdlet.ShouldProcess("Run Task Configuration: $TaskConfigId", "Delete")) {
        Invoke-TfcApi -Uri "/task-configs/$TaskConfigId" -Method DELETE | Out-Null
        return $true
    }
}
