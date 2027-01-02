<#
.SYNOPSIS
    Approves or continues the transfer of a workspace
.DESCRIPTION
    Continues a transfer that waits. When it waits for an approval, this approves it: the workspace in the old organization is deleted,
    and the new one takes its ID. A canceled transfer cannot continue. Only in Terraform Enterprise.
.PARAMETER TransferId
    The ID of the transfer (format: wt-xxxxx)
.EXAMPLE
    Resume-TfcWorkspaceTransfer -TransferId "wt-abc123"
#>
function Resume-TfcWorkspaceTransfer {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TransferId
    )

    if ($PSCmdlet.ShouldProcess("Workspace transfer: $TransferId", "Continue, which can delete the old workspace")) {
        Invoke-TfcApi -Uri "/workspace-transfers/$TransferId/actions/resume" -Method POST | Out-Null
        return $true
    }
}
