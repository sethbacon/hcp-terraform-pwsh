<#
.SYNOPSIS
    Replaces the workspaces that may read the state of a workspace
.DESCRIPTION
    Sets the remote state consumers of a workspace to exactly the given workspaces. An empty list removes all of them. The
    workspace must not share its state with the whole organization.
.PARAMETER WorkspaceId
    The ID of the workspace
.PARAMETER ConsumerWorkspaceIds
    The IDs of the workspaces that may read the state, or an empty list
.EXAMPLE
    Set-TfcRemoteStateConsumer -WorkspaceId "ws-123" -ConsumerWorkspaceIds "ws-456"
.EXAMPLE
    Set-TfcRemoteStateConsumer -WorkspaceId "ws-123" -ConsumerWorkspaceIds @()
#>
function Set-TfcRemoteStateConsumer {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [string[]]$ConsumerWorkspaceIds
    )

    $body = @{
        data = @($ConsumerWorkspaceIds | ForEach-Object { @{ type = 'workspaces'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Replace remote state consumers")) {
        Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/relationships/remote-state-consumers" -Method PATCH -Body $body | Out-Null
        return $true
    }
}
