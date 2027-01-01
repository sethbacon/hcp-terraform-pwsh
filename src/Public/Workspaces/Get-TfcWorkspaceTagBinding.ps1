<#
.SYNOPSIS
    Lists the key-value tags of a workspace
.DESCRIPTION
    Retrieves the tags with a key and a value that are set on the workspace itself. Get-TfcWorkspaceEffectiveTagBinding also
    returns those that the workspace inherits from its project.
.PARAMETER WorkspaceId
    The ID of the workspace
.EXAMPLE
    Get-TfcWorkspaceTagBinding -WorkspaceId "ws-123"
#>
function Get-TfcWorkspaceTagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId
    )

    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/relationships/tag-bindings"
}
