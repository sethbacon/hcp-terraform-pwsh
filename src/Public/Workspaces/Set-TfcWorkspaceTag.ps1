<#
.SYNOPSIS
    Sets tags on a workspace
.DESCRIPTION
    Adds or replaces tags on a workspace. HCP Terraform creates a tag that the organization does not have yet.
.PARAMETER Organization
    The organization name
.PARAMETER Workspace
    The workspace name
.PARAMETER Tags
    Array of tag names to apply
.PARAMETER Replace
    If specified, replaces all existing tags. Otherwise, adds to existing tags.
.EXAMPLE
    Set-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace" -Tags @("environment:prod", "team:platform")
.EXAMPLE
    Set-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace" -Tags @("new-tag") -Replace
.OUTPUTS
    Boolean indicating success
#>
function Set-TfcWorkspaceTag {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Workspace,

        [Parameter(Mandatory = $true)]
        [string[]]$Tags,

        [Parameter()]
        [switch]$Replace
    )

    Write-Verbose "Setting tags on workspace: $Workspace in organization: $Organization"

    $body = @{
        data = @($Tags | ForEach-Object { @{ type = "tags"; attributes = @{ name = $_ } } })
    } | ConvertTo-Json -Depth 10

    try {
        $action = if ($Replace) { "Replace all tags on" } else { "Add tags to" }
        if ($PSCmdlet.ShouldProcess("Workspace: $Workspace", "$action workspace")) {
            $workspaceId = (Get-TfcWorkspace -Organization $Organization -Name $Workspace).data.id
            $uri = "/workspaces/$workspaceId/relationships/tags"
            Invoke-TfcApi -Uri $uri -Method POST -Body $body | Out-Null

            if ($Replace) {
                # The API has no request that replaces tags, so the other ones are removed after the new ones are on.
                $others = @((Invoke-TfcApi -Uri $uri -AllPages).data | Where-Object { $_ -and $_.attributes.name -notin $Tags })
                if ($others) {
                    Write-Verbose "Removing $($others.Count) other tag(s) from workspace"
                    $removal = @{ data = @($others | ForEach-Object { @{ type = "tags"; id = $_.id } }) } | ConvertTo-Json -Depth 10
                    Invoke-TfcApi -Uri $uri -Method DELETE -Body $removal | Out-Null
                }
            }
        }
        return $true
    }
    catch {
        Write-Error "Failed to set tags: $_"
        return $false
    }
}
