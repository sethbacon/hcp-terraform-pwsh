<#
.SYNOPSIS
    Cancels a run of any organization at once
.DESCRIPTION
    Sets a run to canceled without waiting for Terraform to end, for example when it hangs. The state can then be incomplete. Only for site administrators of Terraform Enterprise.
.PARAMETER RunId
    The ID of the run (format: run-xxxxx)
.PARAMETER Comment
    Why the run was canceled
.EXAMPLE
    Stop-TfcAdminRun -RunId "run-abc123" -Comment "The run hangs"
#>
function Stop-TfcAdminRun {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$RunId,

        [Parameter(Mandatory = $false)]
        [string]$Comment
    )

    $body = @{}
    if ($Comment) { $body['comment'] = $Comment }

    if ($PSCmdlet.ShouldProcess("Run: $RunId", "Cancel at once, as site administrator")) {
        return Invoke-TfcApi -Uri "/admin/runs/$RunId/actions/force-cancel" -Method POST -Body ($body | ConvertTo-Json)
    }
}
