<#
.SYNOPSIS
    Gets tags from a workspace
.DESCRIPTION
    Retrieves all tags assigned to a workspace
.PARAMETER Organization
    The organization name
.PARAMETER Workspace
    The workspace name
.EXAMPLE
    Get-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace"
.OUTPUTS
    Array of tag objects
#>
function Get-TfcWorkspaceTag {
    [OutputType([object[]])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Workspace
    )

    Write-Verbose "Getting tags for workspace: $Workspace in organization: $Organization"
    $workspaceId = (Get-TfcWorkspace -Organization $Organization -Name $Workspace).data.id
    return @((Invoke-TfcApi -Uri "/workspaces/$workspaceId/relationships/tags" -AllPages).data)
}
