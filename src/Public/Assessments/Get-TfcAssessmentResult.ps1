<#
.SYNOPSIS
    Get assessment results for a workspace
.DESCRIPTION
    Retrieves drift detection and health check assessment results
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAssessmentResult -WorkspaceId ws-abc123
#>
function Get-TfcAssessmentResult {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcConnection
    Write-Verbose "Getting assessment results for workspace: $WorkspaceId"
    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/assessment-results" -Method GET -AllPages:$AllPages
}
