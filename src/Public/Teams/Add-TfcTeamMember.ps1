<#
.SYNOPSIS
    Adds members to a team
.DESCRIPTION
    Adds one or more organization members to a team, by their organization membership IDs or their user names
.PARAMETER TeamId
    The team ID
.PARAMETER OrganizationMembershipIds
    Array of organization membership IDs to add to the team
.PARAMETER Usernames
    The user names to add to the team. The users must have accepted the invitation to the organization
.EXAMPLE
    Add-TfcTeamMember -TeamId "team-abc123" -OrganizationMembershipIds @("ou-123", "ou-456")
.EXAMPLE
    Add-TfcTeamMember -TeamId "team-abc123" -Usernames "octocat", "octodog"
#>
function Add-TfcTeamMember {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Membership')]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [string]$TeamId,
        [Parameter(Mandatory = $true, Position = 1, ParameterSetName = 'Membership')]
        [string[]]$OrganizationMembershipIds,
        [Parameter(Mandatory = $true, ParameterSetName = 'User')]
        [string[]]$Usernames
    )

    Initialize-TfcConnection

    # For users the API takes the name as the ID.
    $type, $members = if ($Usernames) { 'users', $Usernames } else { 'organization-memberships', $OrganizationMembershipIds }
    $body = @{
        data = @($members | ForEach-Object {
            @{
                type = $type
                id = $_
            }
        })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Team '$TeamId'", "Add members")) {
        Write-Verbose "Adding members to team: $TeamId"
        Invoke-TfcApi -Uri "/teams/$TeamId/relationships/$type" -Method POST -Body $body | Out-Null
        return $true
    }
}
