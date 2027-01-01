<#
.SYNOPSIS
    Creates a new team
.DESCRIPTION
    Creates a new team in a Terraform Cloud organization
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The team name
.PARAMETER Visibility
    Team visibility: 'secret' (default), 'organization'
.PARAMETER OrganizationAccess
    Hashtable of organization-level permissions (manage-workspaces, manage-policies, etc.)
.PARAMETER SsoTeamId
    The ID of the group in your identity provider that belongs to the team. With single sign-on, HCP Terraform adds the people of this
    group to the team
.PARAMETER AllowMemberTokenManagement
    Whether the members of the team can manage its tokens (default: $true)
.EXAMPLE
    New-TfcTeam -Organization "my-org" -Name "developers"
.EXAMPLE
    New-TfcTeam -Organization "my-org" -Name "developers" -SsoTeamId "my-identity-provider-group" -AllowMemberTokenManagement $false
.EXAMPLE
    New-TfcTeam -Organization "my-org" -Name "admins" -OrganizationAccess @{ "manage-workspaces" = $true }
.OUTPUTS
    PSCustomObject representing the created team
#>
function New-TfcTeam {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter()]
        [ValidateSet('secret', 'organization')]
        [string]$Visibility = 'secret',

        [Parameter()]
        [hashtable]$OrganizationAccess,

        [Parameter()]
        [string]$SsoTeamId,

        [Parameter()]
        [bool]$AllowMemberTokenManagement
    )

    $attributes = @{
        name = $Name
        visibility = $Visibility
    }

    if ($OrganizationAccess) {
        $attributes['organization-access'] = $OrganizationAccess
    }

    if ($PSBoundParameters.ContainsKey('SsoTeamId')) {
        $attributes['sso-team-id'] = $SsoTeamId
    }

    if ($PSBoundParameters.ContainsKey('AllowMemberTokenManagement')) {
        $attributes['allow-member-token-management'] = $AllowMemberTokenManagement
    }

    $body = @{
        data = @{
            type = "teams"
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating team: $Name in organization: $Organization"
    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create team: $Name")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/teams" -Method POST -Body $body
    }
}
