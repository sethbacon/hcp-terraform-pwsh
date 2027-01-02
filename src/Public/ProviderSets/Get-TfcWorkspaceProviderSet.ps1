<#
.SYNOPSIS
    Lists the provider sets of a workspace
.DESCRIPTION
    Retrieves the provider sets of one workspace.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcWorkspaceProviderSet -WorkspaceId "ws-123"
#>
function Get-TfcWorkspaceProviderSet {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/provider-sets" -AllPages:$AllPages
}
