<#
.SYNOPSIS
    Stops other workspaces from reading the state of a workspace
.DESCRIPTION
    Removes remote state consumers from a workspace. The workspace must not share its state with the whole organization.
.PARAMETER WorkspaceId
    The ID of the workspace
.PARAMETER ConsumerWorkspaceIds
    The IDs of the workspaces that may no longer read the state
.EXAMPLE
    Remove-TfcRemoteStateConsumer -WorkspaceId "ws-123" -ConsumerWorkspaceIds "ws-456"
#>
function Remove-TfcRemoteStateConsumer {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [string[]]$ConsumerWorkspaceIds
    )

    $body = @{
        data = @($ConsumerWorkspaceIds | ForEach-Object { @{ type = 'workspaces'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Remove remote state consumers")) {
        Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/relationships/remote-state-consumers" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
