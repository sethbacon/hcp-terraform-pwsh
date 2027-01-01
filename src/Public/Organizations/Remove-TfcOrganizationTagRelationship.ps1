<#
.SYNOPSIS
    Removes workspace relationships from a tag
.DESCRIPTION
    Removes the association between one or more workspaces and a specific tag
.PARAMETER TagId
    The tag ID
.PARAMETER WorkspaceIds
    Array of workspace IDs to remove from the tag
.EXAMPLE
    Remove-TfcOrganizationTagRelationship -TagId "tag-abc123" -WorkspaceIds @("ws-123", "ws-456")
#>
function Remove-TfcOrganizationTagRelationship {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TagId,
        [Parameter(Mandatory = $true)]
        [string[]]$WorkspaceIds
    )

    Initialize-TfcConnection

    $body = @{
        data = @(
            @{
                type = "tags"
                id = $TagId
            }
        )
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Tag '$TagId'", "Remove workspace relationships")) {
        Write-Verbose "Removing workspace relationships from tag: $TagId"
        # DELETE /tags/:id/relationships/workspaces answers 204 but removes nothing.
        foreach ($workspaceId in $WorkspaceIds) {
            Invoke-TfcApi -Uri "/workspaces/$workspaceId/relationships/tags" -Method DELETE -Body $body
        }
    }
}
