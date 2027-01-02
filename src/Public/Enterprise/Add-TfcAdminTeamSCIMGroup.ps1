<#
.SYNOPSIS
    Connects a team to a group of the identity provider
.DESCRIPTION
    Makes the members of a SCIM group the members of a team. Users who are not in the group lose their place in the team; service accounts
    stay. Only for site administrators of Terraform Enterprise.
.PARAMETER TeamId
    The ID of the team (format: team-xxxxx)
.PARAMETER SCIMGroupId
    The ID of the group. Get-TfcAdminSCIMGroup lists them
.EXAMPLE
    Add-TfcAdminTeamSCIMGroup -TeamId "team-abc123" -SCIMGroupId "ef498761-2cc7-4569-9bd9-970a270dbb88"
#>
function Add-TfcAdminTeamSCIMGroup {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId,

        [Parameter(Mandatory = $true)]
        [string]$SCIMGroupId
    )

    $body = @{ data = @{ type = 'scim-group-mapping'; attributes = @{ 'scim-group-id' = $SCIMGroupId } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Team: $TeamId", "Replace its users by those of SCIM group $SCIMGroupId")) {
        Invoke-TfcApi -Uri "/admin/teams/$TeamId/scim-group-mapping" -Method POST -Body $body | Out-Null
        return $true
    }
}
