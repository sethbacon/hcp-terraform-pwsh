<#
.SYNOPSIS
    Sets key-value tags of a workspace
.DESCRIPTION
    Adds tags with a key and a value to a workspace, and changes the value of those that exist. Other tags stay, unless
    -Replace is given. A workspace can have 10 tags of its own.
.PARAMETER WorkspaceId
    The ID of the workspace
.PARAMETER TagBindings
    The tags, each a hashtable with key and value. With -Replace it may be an empty list, which removes all tags
.PARAMETER Replace
    Remove the tags of the workspace that are not in TagBindings
.EXAMPLE
    Set-TfcWorkspaceTagBinding -WorkspaceId "ws-123" -TagBindings @{ key = "env"; value = "production" }
.EXAMPLE
    Set-TfcWorkspaceTagBinding -WorkspaceId "ws-123" -TagBindings @() -Replace
#>
function Set-TfcWorkspaceTagBinding {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [hashtable[]]$TagBindings,

        [Parameter(Mandatory = $false)]
        [switch]$Replace
    )

    if (-not $TagBindings -and -not $Replace) {
        throw "TagBindings is empty. Add -Replace to remove all tags."
    }

    $body = @{
        data = @($TagBindings | ForEach-Object { @{ type = 'tag-bindings'; attributes = @{ key = $_.key; value = $_.value } } })
    } | ConvertTo-Json -Depth 10

    $method, $action = if ($Replace) { 'PATCH', 'Replace all tag bindings' } else { 'POST', 'Set tag bindings' }
    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", $action)) {
        Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/relationships/tag-bindings" -Method $method -Body $body | Out-Null
        return Get-TfcWorkspaceTagBinding -WorkspaceId $WorkspaceId
    }
}
