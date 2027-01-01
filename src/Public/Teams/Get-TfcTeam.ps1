<#
.SYNOPSIS
    Gets teams for an organization
.DESCRIPTION
    Retrieves teams from a Terraform Cloud organization
.PARAMETER Organization
    The organization name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Search
    Only list teams with this text in their name
.PARAMETER Name
    Only list teams with one of these names
.EXAMPLE
    Get-TfcTeam -Organization "my-org"
.EXAMPLE
    Get-TfcTeam -Organization "my-org" -Name "owners", "developers"
.OUTPUTS
    PSCustomObject representing the organization's teams
#>
function Get-TfcTeam {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [string[]]$Name
    )

    Write-Verbose "Getting teams for organization: $Organization"
    $uri = "/organizations/$Organization/teams" + (ConvertTo-FilterQuery ([ordered]@{
        'q'             = $Search
        'filter[names]' = $Name
    }))
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
