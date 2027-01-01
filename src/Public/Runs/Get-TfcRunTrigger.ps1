<#
.SYNOPSIS
    Gets run triggers for a workspace
.DESCRIPTION
    Retrieves run triggers that link workspaces together for orchestration
.PARAMETER WorkspaceId
    The workspace ID to get triggers for
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Type
    'inbound' (default): the triggers that start runs in the workspace. 'outbound': the triggers that
    start runs in other workspaces.
.EXAMPLE
    Get-TfcRunTrigger -WorkspaceId "ws-123"
.EXAMPLE
    Get-TfcRunTrigger -WorkspaceId "ws-123" -Type outbound
.OUTPUTS
    PSCustomObject representing run triggers
#>
function Get-TfcRunTrigger {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [ValidateSet('inbound', 'outbound')]
        [string]$Type = 'inbound'
    )

    if (-not (Test-WorkspaceIdFormat -WorkspaceId $WorkspaceId)) {
        throw "Invalid workspace ID format. Expected format: ws-xxxxxxxxxx"
    }

    Write-Verbose "Getting run triggers for workspace: $WorkspaceId"
    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/run-triggers?filter%5Brun-trigger%5D%5Btype%5D=$Type" -AllPages:$AllPages
}
