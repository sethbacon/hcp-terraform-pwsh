<#
.SYNOPSIS
    Gets the outputs of a workspace
.DESCRIPTION
    Retrieves the output values in the current state of a workspace. It needs no permission to read the state, and returns
    sensitive values as null.
.PARAMETER WorkspaceId
    The ID of the workspace
.EXAMPLE
    Get-TfcCurrentStateVersionOutput -WorkspaceId "ws-123"
.EXAMPLE
    (Get-TfcCurrentStateVersionOutput -WorkspaceId "ws-123").data.attributes | Select-Object name, value
#>
function Get-TfcCurrentStateVersionOutput {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId
    )

    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/current-state-version-outputs"
}
