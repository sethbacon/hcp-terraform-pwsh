<#
.SYNOPSIS
    Shows which group of the identity provider a team has
.DESCRIPTION
    Shows the SCIM group that decides who is in a team. Only for site administrators of Terraform Enterprise.
.PARAMETER TeamId
    The ID of the team (format: team-xxxxx)
.EXAMPLE
    Get-TfcAdminTeamSCIMGroup -TeamId "team-abc123"
#>
function Get-TfcAdminTeamSCIMGroup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId
    )

    return Invoke-TfcApi -Uri "/admin/teams/$TeamId/scim-group-mapping"
}
