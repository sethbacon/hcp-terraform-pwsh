<#
.SYNOPSIS
    List change requests for a workspace
.DESCRIPTION
    Retrieves all change requests for a workspace
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER Archived
    $true returns only archived change requests, $false only the others. Without it, you get both
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcChangeRequest -WorkspaceId "ws-abc123" -Archived $false
.EXAMPLE
    Get-TfcChangeRequest -WorkspaceId ws-abc123
#>
function Get-TfcChangeRequest {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [bool]$Archived,

        [switch]$AllPages
    )

    Initialize-TfcConnection
    Write-Verbose "Getting change requests for workspace: $WorkspaceId"
    $uri = "/workspaces/$WorkspaceId/change-requests"
    if ($PSBoundParameters.ContainsKey('Archived')) { $uri += "?archive=$("$Archived".ToLower())" }
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
