<#
.SYNOPSIS
    Disconnects a team from its group of the identity provider
.DESCRIPTION
    Ends the connection of a team with a SCIM group. The current members stay in the team. Only for site administrators of Terraform Enterprise.
.PARAMETER TeamId
    The ID of the team (format: team-xxxxx)
.EXAMPLE
    Remove-TfcAdminTeamSCIMGroup -TeamId "team-abc123"
#>
function Remove-TfcAdminTeamSCIMGroup {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId
    )

    if ($PSCmdlet.ShouldProcess("Team: $TeamId", "Disconnect from its SCIM group")) {
        Invoke-TfcApi -Uri "/admin/teams/$TeamId/scim-group-mapping" -Method DELETE | Out-Null
        return $true
    }
}
