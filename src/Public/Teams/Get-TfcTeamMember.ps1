<#
.SYNOPSIS
    Lists members of a team
.DESCRIPTION
    Retrieves all organization membership relationships for a specific team
.PARAMETER TeamId
    The team ID
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcTeamMember -TeamId "team-abc123"
#>
function Get-TfcTeamMember {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcConnection

    Write-Verbose "Listing members of team: $TeamId"
    return Invoke-TfcApi -Uri "/teams/$TeamId/relationships/organization-memberships" -Method GET -AllPages:$AllPages
}
