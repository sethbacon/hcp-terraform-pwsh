<#
.SYNOPSIS
    Gets tags from a workspace
.DESCRIPTION
    Retrieves all tags assigned to a workspace
.PARAMETER Organization
    The organization name
.PARAMETER Workspace
    The workspace name
.PARAMETER WorkspaceId
    The ID of the workspace, in place of its organization and name
.EXAMPLE
    Get-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace"
.EXAMPLE
    Get-TfcWorkspaceTag -WorkspaceId "ws-abc123"
.OUTPUTS
    Array of tag objects
#>
function Get-TfcWorkspaceTag {
    [OutputType([object[]])]
    [CmdletBinding(DefaultParameterSetName = 'Name')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Name')]
        [string]$Organization,

        [Parameter(Mandatory = $true, Position = 1, ParameterSetName = 'Name')]
        [string]$Workspace,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$WorkspaceId
    )

    if (-not $WorkspaceId) {
        Write-Verbose "Getting tags for workspace: $Workspace in organization: $Organization"
        $WorkspaceId = (Get-TfcWorkspace -Organization $Organization -Name $Workspace).data.id
    }
    return @((Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/relationships/tags" -AllPages).data)
}
