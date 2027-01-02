<#
.SYNOPSIS
    Removes a data retention policy
.DESCRIPTION
    Removes the policy of a workspace, an organization, or all organizations. Then the policy of the organization or of all organizations
    applies, and without one, Terraform Enterprise keeps all data. Only in Terraform Enterprise.
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER Organization
    The name of the organization
.PARAMETER SiteWide
    The setting for all organizations. Only for site administrators
.EXAMPLE
    Remove-TfcDataRetentionPolicy -WorkspaceId "ws-abc123"
#>
function Remove-TfcDataRetentionPolicy {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Workspace')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Workspace')]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Organization')]
        [string]$Organization,

        [Parameter(Mandatory = $true, ParameterSetName = 'Site')]
        [switch]$SiteWide
    )

    $uri = Get-DataRetentionPolicyUri -WorkspaceId $WorkspaceId -Organization $Organization -SiteWide:$SiteWide
    $target = if ($SiteWide) { 'All organizations' } else { "$($PSCmdlet.ParameterSetName): $WorkspaceId$Organization" }

    if ($PSCmdlet.ShouldProcess($target, 'Remove the data retention policy')) {
        Invoke-TfcApi -Uri $uri -Method DELETE | Out-Null
        return $true
    }
}
