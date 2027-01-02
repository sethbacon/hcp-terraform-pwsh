<#
.SYNOPSIS
    Cancels the transfer of a workspace
.DESCRIPTION
    Cancels a transfer before it deletes the workspace in the old organization. That workspace stays locked, and the new one stays, too:
    unlock the one and delete the other yourself. Only in Terraform Enterprise.
.PARAMETER TransferId
    The ID of the transfer (format: wt-xxxxx)
.EXAMPLE
    Stop-TfcWorkspaceTransfer -TransferId "wt-abc123"
#>
function Stop-TfcWorkspaceTransfer {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TransferId
    )

    if ($PSCmdlet.ShouldProcess("Workspace transfer: $TransferId", "Cancel")) {
        Invoke-TfcApi -Uri "/workspace-transfers/$TransferId/actions/cancel" -Method POST | Out-Null
        return $true
    }
}
