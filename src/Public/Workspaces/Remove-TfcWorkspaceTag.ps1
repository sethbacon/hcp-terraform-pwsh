<#
.SYNOPSIS
    Removes tags from a workspace
.DESCRIPTION
    Removes tags that have a name only from a workspace. Remove tags that have a key and a value with
    Set-TfcWorkspaceTagBinding -Replace. HCP Terraform deletes a tag that no workspace uses any more.
.PARAMETER Organization
    The name of the organization
.PARAMETER Workspace
    The name of the workspace
.PARAMETER Tags
    The names of the tags to remove
.EXAMPLE
    Remove-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace" -Tags "old", "unused"
#>
function Remove-TfcWorkspaceTag {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Workspace,

        [Parameter(Mandatory = $true)]
        [string[]]$Tags
    )

    $body = @{
        data = @($Tags | ForEach-Object { @{ type = 'tags'; attributes = @{ name = $_ } } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Workspace: $Workspace", "Remove tags")) {
        $workspaceId = (Get-TfcWorkspace -Organization $Organization -Name $Workspace).data.id
        Invoke-TfcApi -Uri "/workspaces/$workspaceId/relationships/tags" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
