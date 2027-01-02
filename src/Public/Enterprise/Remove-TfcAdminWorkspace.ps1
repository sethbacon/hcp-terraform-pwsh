<#
.SYNOPSIS
    Deletes a workspace of any organization
.DESCRIPTION
    Deletes a workspace with its state, also when you are not a member of its organization. It does not destroy the resources.
    Only for site administrators of Terraform Enterprise.
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.EXAMPLE
    Remove-TfcAdminWorkspace -WorkspaceId "ws-abc123"
#>
function Remove-TfcAdminWorkspace {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId
    )

    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Delete as site administrator")) {
        Invoke-TfcApi -Uri "/admin/workspaces/$WorkspaceId" -Method DELETE | Out-Null
        return $true
    }
}
