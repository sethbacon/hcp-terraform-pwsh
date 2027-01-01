<#
.SYNOPSIS
    Shows detailed workspace information with relationships
.DESCRIPTION
    Retrieves detailed information about a workspace including optional relationships
.PARAMETER Organization
    The name of the organization
.PARAMETER WorkspaceName
    The name of the workspace
.PARAMETER WorkspaceId
    The ID of the workspace, in place of its organization and name
.PARAMETER Include
    Optional array of relationships to include (current-run, outputs, readme, etc.)
.EXAMPLE
    Show-TfcWorkspace -Organization "my-org" -WorkspaceName "my-workspace"
.EXAMPLE
    Show-TfcWorkspace -Organization "my-org" -WorkspaceName "my-workspace" -Include @('current-run', 'outputs')
.EXAMPLE
    Show-TfcWorkspace -WorkspaceId "ws-abc123"
.OUTPUTS
    PSCustomObject representing the workspace with included relationships
#>
function Show-TfcWorkspace {
    [CmdletBinding(DefaultParameterSetName = 'Name')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Name')]
        [string]$Organization,

        [Parameter(Mandatory = $true, Position = 1, ParameterSetName = 'Name')]
        [string]$WorkspaceName,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false, Position = 2)]
        [ValidateSet('organization', 'current-run', 'latest-run', 'outputs', 'current-state-version', 'current-configuration-version', 'agent-pool', 'readme')]
        [string[]]$Include
    )

    $uri = if ($WorkspaceId) { "/workspaces/$WorkspaceId" } else { "/organizations/$Organization/workspaces/$WorkspaceName" }

    if ($Include) {
        $includeParam = $Include -join ','
        $uri += "?include=$includeParam"
        Write-Verbose "Retrieving workspace $WorkspaceName$WorkspaceId with relationships: $includeParam"
    } else {
        Write-Verbose "Retrieving workspace: $WorkspaceName$WorkspaceId"
    }

    return Invoke-TfcApi -Uri $uri
}
