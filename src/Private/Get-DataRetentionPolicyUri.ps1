# The address of the data retention policy of a workspace, an organization, or all organizations.
function Get-DataRetentionPolicyUri {
    [OutputType([string])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$SiteWide
    )

    if ($WorkspaceId) { return "/workspaces/$WorkspaceId/relationships/data-retention-policy" }
    if ($Organization) { return "/organizations/$Organization/relationships/data-retention-policy" }
    if ($SiteWide) { return '/admin/data-retention-policy-settings' }
    throw 'Give -WorkspaceId, -Organization or -SiteWide'
}
