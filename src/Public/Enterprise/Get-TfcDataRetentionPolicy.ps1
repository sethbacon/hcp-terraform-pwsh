<#
.SYNOPSIS
    Shows how long Terraform Enterprise keeps data
.DESCRIPTION
    Retrieves the data retention policy of a workspace, an organization, or all organizations. A workspace without a policy of its own
    shows the one of its organization. Without any policy, Terraform Enterprise keeps all data. Only in Terraform Enterprise.
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER Organization
    The name of the organization
.PARAMETER SiteWide
    The setting for all organizations. Only for site administrators
.EXAMPLE
    Get-TfcDataRetentionPolicy -WorkspaceId "ws-abc123"
.EXAMPLE
    Get-TfcDataRetentionPolicy -SiteWide
#>
function Get-TfcDataRetentionPolicy {
    [CmdletBinding(DefaultParameterSetName = 'Workspace')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Workspace')]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Organization')]
        [string]$Organization,

        [Parameter(Mandatory = $true, ParameterSetName = 'Site')]
        [switch]$SiteWide
    )

    return Invoke-TfcApi -Uri (Get-DataRetentionPolicyUri -WorkspaceId $WorkspaceId -Organization $Organization -SiteWide:$SiteWide)
}
