<#
.SYNOPSIS
    Lists the key-value tags that apply to a workspace
.DESCRIPTION
    Retrieves the tags with a key and a value of the workspace, with those that it inherits from its project.
.PARAMETER WorkspaceId
    The ID of the workspace
.EXAMPLE
    Get-TfcWorkspaceEffectiveTagBinding -WorkspaceId "ws-123"
#>
function Get-TfcWorkspaceEffectiveTagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId
    )

    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/effective-tag-bindings"
}
