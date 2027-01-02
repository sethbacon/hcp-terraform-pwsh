<#
.SYNOPSIS
    Updates an existing team
.DESCRIPTION
    Updates properties of an existing team
.PARAMETER TeamId
    The team ID
.PARAMETER Name
    New name for the team (optional)
.PARAMETER Visibility
    New visibility setting (optional): 'secret', 'organization'
.PARAMETER OrganizationAccess
    Updated organization-level permissions (optional)
.PARAMETER SsoTeamId
    The ID of the group in your identity provider that belongs to the team. With single sign-on, HCP Terraform adds the people of this
    group to the team. An empty text removes the ID
.PARAMETER AllowMemberTokenManagement
    Whether the members of the team can manage its tokens
.PARAMETER AllowTeamTokenManagement
    Whether the team can have team tokens
.EXAMPLE
    Update-TfcTeam -TeamId "team-abc123" -Name "new-name"
.EXAMPLE
    Update-TfcTeam -TeamId "team-abc123" -AllowMemberTokenManagement $false
.EXAMPLE
    Update-TfcTeam -TeamId "team-abc123" -OrganizationAccess @{ "manage-policies" = $true }
.OUTPUTS
    PSCustomObject representing the updated team
#>
function Update-TfcTeam {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId,

        [Parameter()]
        [string]$Name,

        [Parameter()]
        [ValidateSet('secret', 'organization')]
        [string]$Visibility,

        [Parameter()]
        [hashtable]$OrganizationAccess,

        [Parameter()]
        [string]$SsoTeamId,

        [Parameter()]
        [bool]$AllowMemberTokenManagement,

        [Parameter(Mandatory = $false)]
        [bool]$AllowTeamTokenManagement
    )

    $attributes = @{}

    if ($PSBoundParameters.ContainsKey('Name')) {
        $attributes['name'] = $Name
    }

    if ($PSBoundParameters.ContainsKey('Visibility')) {
        $attributes['visibility'] = $Visibility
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

    if ($PSBoundParameters.ContainsKey('AllowTeamTokenManagement')) {
        $attributes['allow-team-token-management'] = $AllowTeamTokenManagement
    }

    if ($attributes.Count -eq 0) {
        Write-Error "At least one attribute must be specified for update"
        return
    }

    $body = @{
        data = @{
            type = "teams"
            id = $TeamId
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Updating team: $TeamId"
    if ($PSCmdlet.ShouldProcess("Team: $TeamId", "Update team")) {
        return Invoke-TfcApi -Uri "/teams/$TeamId" -Method PATCH -Body $body
    }
}
