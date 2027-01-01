<#
.SYNOPSIS
    Lists members of a team
.DESCRIPTION
    Retrieves all organization membership relationships for a specific team
.PARAMETER TeamId
    The team ID
.EXAMPLE
    Get-TfcTeamMember -TeamId "team-abc123"
#>
function Get-TfcTeamMember {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId
    )

    Initialize-TfcConnection

    Write-Verbose "Listing members of team: $TeamId"
    return Invoke-TfcApi -Uri "/teams/$TeamId/relationships/organization-memberships" -Method GET
}
