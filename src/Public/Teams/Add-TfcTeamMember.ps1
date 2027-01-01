<#
.SYNOPSIS
    Adds members to a team
.DESCRIPTION
    Adds one or more organization members to a team using their organization membership IDs
.PARAMETER TeamId
    The team ID
.PARAMETER OrganizationMembershipIds
    Array of organization membership IDs to add to the team
.EXAMPLE
    Add-TfcTeamMember -TeamId "team-abc123" -OrganizationMembershipIds @("ou-123", "ou-456")
#>
function Add-TfcTeamMember {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId,
        [Parameter(Mandatory = $true)]
        [string[]]$OrganizationMembershipIds
    )

    Initialize-TfcConnection

    $body = @{
        data = @($OrganizationMembershipIds | ForEach-Object {
            @{
                type = "organization-memberships"
                id = $_
            }
        })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Team '$TeamId'", "Add members")) {
        Write-Verbose "Adding members to team: $TeamId"
        Invoke-TfcApi -Uri "/teams/$TeamId/relationships/organization-memberships" -Method POST -Body $body | Out-Null
        return $true
    }
}
