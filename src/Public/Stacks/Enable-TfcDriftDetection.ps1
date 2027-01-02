<#
.SYNOPSIS
    Enable drift detection for a workspace
.DESCRIPTION
    Turns on the health assessments of a workspace, which include drift detection
.PARAMETER WorkspaceId
    The ID of the workspace
.EXAMPLE
    Enable-TfcDriftDetection -WorkspaceId "ws-123"
.OUTPUTS
    PSCustomObject representing drift detection configuration
#>
function Enable-TfcDriftDetection {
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
                    "assessments-enabled" = $true
                }
            }
        } | ConvertTo-Json -Depth 10

        if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Enable drift detection")) {
            Write-Verbose "Enabling drift detection for workspace: $WorkspaceId"
            return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId" -Method PATCH -Body $body
        }
    }
    catch {
        throw "Failed to enable drift detection: $($_.Exception.Message)"
    }
}
