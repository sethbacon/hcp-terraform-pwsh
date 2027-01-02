<#
.SYNOPSIS
    Pauses or continues the updates of a team by its group
.DESCRIPTION
    Stops or continues changes to a team by the SCIM group that it is connected to. When it continues, the team gets the current members
    of the group. Only for site administrators of Terraform Enterprise.
.PARAMETER TeamId
    The ID of the team (format: team-xxxxx)
.PARAMETER Paused
    $true stops the changes for a while, $false continues
.EXAMPLE
    Update-TfcAdminTeamSCIMGroup -TeamId "team-abc123" -Paused $true
#>
function Update-TfcAdminTeamSCIMGroup {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId,

        [Parameter(Mandatory = $true)]
        [bool]$Paused
    )

    $body = @{ data = @{ type = 'scim-group-mapping'; attributes = @{ 'scim-sync-paused' = $Paused } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Team: $TeamId", "$(if ($Paused) { 'Pause' } else { 'Continue' }) the updates by its SCIM group")) {
        Invoke-TfcApi -Uri "/admin/teams/$TeamId/scim-group-mapping" -Method PATCH -Body $body | Out-Null
        return $true
    }
}
