<#
.SYNOPSIS
    Disable drift detection for a workspace
.DESCRIPTION
    Turns off the health assessments of a workspace, which include drift detection
.PARAMETER WorkspaceId
    The ID of the workspace
.EXAMPLE
    Disable-TfcDriftDetection -WorkspaceId "ws-123"
#>
function Disable-TfcDriftDetection {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId
    )

    try {
        Initialize-TfcConnection

        $body = @{
            data = @{
                type = "workspaces"
                attributes = @{
                    "assessments-enabled" = $false
                }
            }
        } | ConvertTo-Json -Depth 10

        if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Disable drift detection")) {
            Write-Verbose "Disabling drift detection for workspace: $WorkspaceId"
            return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId" -Method PATCH -Body $body
        }
    }
    catch {
        throw "Failed to disable drift detection: $($_.Exception.Message)"
    }
}
