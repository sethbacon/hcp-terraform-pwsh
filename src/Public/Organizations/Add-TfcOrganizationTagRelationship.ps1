<#
.SYNOPSIS
    Adds workspace relationships to a tag
.DESCRIPTION
    Associates one or more workspaces with a specific tag by creating tag-workspace relationships
.PARAMETER TagId
    The tag ID
.PARAMETER WorkspaceIds
    Array of workspace IDs to associate with the tag
.EXAMPLE
    Add-TfcOrganizationTagRelationship -TagId "tag-abc123" -WorkspaceIds @("ws-123", "ws-456")
#>
function Add-TfcOrganizationTagRelationship {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TagId,
        [Parameter(Mandatory = $true)]
        [string[]]$WorkspaceIds
    )

    Initialize-TfcConnection

    $body = @{
        data = @($WorkspaceIds | ForEach-Object {
            @{
                type = "workspaces"
                id = $_
            }
        })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Tag '$TagId'", "Add workspace relationships")) {
        Write-Verbose "Adding workspace relationships to tag: $TagId"
        return Invoke-TfcApi -Uri "/tags/$TagId/relationships/workspaces" -Method POST -Body $body
    }
}
