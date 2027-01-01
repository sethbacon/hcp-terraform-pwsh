<#
.SYNOPSIS
    Gets details of a team member
.DESCRIPTION
    Retrieves details of a specific organization membership within a team
.PARAMETER TeamId
    The team ID
.PARAMETER OrganizationMembershipId
    The organization membership ID
.EXAMPLE
    Get-TfcTeamMemberDetails -TeamId "team-abc123" -OrganizationMembershipId "ou-xyz789"
#>
function Get-TfcTeamMemberDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId,
        [Parameter(Mandatory = $true)]
        [string]$OrganizationMembershipId
    )

    Initialize-TfcConnection

    Write-Verbose "Getting details for member: $OrganizationMembershipId in team: $TeamId"
    return Invoke-TfcApi -Uri "/teams/$TeamId/relationships/organization-memberships/$OrganizationMembershipId" -Method GET
}
