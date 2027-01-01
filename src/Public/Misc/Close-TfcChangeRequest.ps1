<#
.SYNOPSIS
    Archives a change request
.DESCRIPTION
    Archives a change request that is done. You can still see it afterwards.
.PARAMETER ChangeRequestId
    The ID of the change request (format: wscr-xxxxx)
.EXAMPLE
    Close-TfcChangeRequest -ChangeRequestId "wscr-abc123"
#>
function Close-TfcChangeRequest {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ChangeRequestId
    )

    if ($PSCmdlet.ShouldProcess("Change request: $ChangeRequestId", "Archive change request")) {
        return Invoke-TfcApi -Uri "/change-requests/$ChangeRequestId/actions/archive" -Method POST
    }
}
