<#
.SYNOPSIS
    Removes members from a team
.DESCRIPTION
    Removes one or more organization members from a team, by their organization membership IDs or their user names
.PARAMETER TeamId
    The team ID
.PARAMETER OrganizationMembershipIds
    Array of organization membership IDs to remove from the team
.PARAMETER Usernames
    The user names to remove from the team
.EXAMPLE
    Remove-TfcTeamMember -TeamId "team-abc123" -OrganizationMembershipIds @("ou-123", "ou-456")
.EXAMPLE
    Remove-TfcTeamMember -TeamId "team-abc123" -Usernames "octocat", "octodog"
#>
function Remove-TfcTeamMember {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High', DefaultParameterSetName = 'Membership')]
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

    if ($PSCmdlet.ShouldProcess("Team '$TeamId'", "Remove members")) {
        Write-Verbose "Removing members from team: $TeamId"
        Invoke-TfcApi -Uri "/teams/$TeamId/relationships/$type" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
