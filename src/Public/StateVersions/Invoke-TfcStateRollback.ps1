<#
.SYNOPSIS
    Rollback workspace to previous state
.DESCRIPTION
    Rolls back a workspace to a previous state version. Lock the workspace first.
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER StateVersionId
    The ID of the state version to roll back to (format: sv-xxxxx)
.EXAMPLE
    Invoke-TfcStateRollback -WorkspaceId ws-abc123 -StateVersionId sv-xyz789
#>
function Invoke-TfcStateRollback {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,
        [Parameter(Mandatory = $true)]
        [string]$StateVersionId
    )

    Initialize-TfcConnection

    $body = @{
        data = @{
            type = "state-versions"
            relationships = @{
                "rollback-state-version" = @{
                    data = @{
                        type = "state-versions"
                        id = $StateVersionId
                    }
                }
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Rollback to state version: $StateVersionId")) {
        Write-Verbose "Rolling back workspace $WorkspaceId to state version: $StateVersionId"
        return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/state-versions" -Method PATCH -Body $body
    }
}
