<#
.SYNOPSIS
    Get drift detection status
.DESCRIPTION
    Retrieves the latest health assessment of a workspace, which shows whether its resources have drifted
.PARAMETER WorkspaceId
    The ID of the workspace
.EXAMPLE
    Get-TfcDriftStatus -WorkspaceId "ws-123"
.OUTPUTS
    PSCustomObject representing the latest assessment result
#>
function Get-TfcDriftStatus {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId
    )

    try {
        Initialize-TfcConnection
        Write-Verbose "Getting drift detection status for workspace: $WorkspaceId"
        return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/current-assessment-result" -Method GET
    }
    catch {
        throw "Failed to get drift detection status: $($_.Exception.Message)"
    }
}
