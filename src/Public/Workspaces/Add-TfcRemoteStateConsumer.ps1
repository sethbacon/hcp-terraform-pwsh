<#
.SYNOPSIS
    Lets other workspaces read the state of a workspace
.DESCRIPTION
    Adds remote state consumers to a workspace and keeps the existing ones. The workspace must not share its state with the
    whole organization.
.PARAMETER WorkspaceId
    The ID of the workspace
.PARAMETER ConsumerWorkspaceIds
    The IDs of the workspaces that may read the state
.EXAMPLE
    Add-TfcRemoteStateConsumer -WorkspaceId "ws-123" -ConsumerWorkspaceIds "ws-456", "ws-789"
#>
function Add-TfcRemoteStateConsumer {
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

    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Add remote state consumers")) {
        Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/relationships/remote-state-consumers" -Method POST -Body $body | Out-Null
        return $true
    }
}
