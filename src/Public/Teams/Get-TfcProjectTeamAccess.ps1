<#
.SYNOPSIS
    Lists team access for a project
.DESCRIPTION
    Retrieves all team access configurations for a specific project
.PARAMETER ProjectId
    The project ID
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcProjectTeamAccess -ProjectId "prj-abc123"
#>
function Get-TfcProjectTeamAccess {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcConnection

    Write-Verbose "Listing team access for project: $ProjectId"
    return Invoke-TfcApi -Uri "/team-projects?filter%5Bproject%5D%5Bid%5D=$ProjectId" -Method GET -AllPages:$AllPages
}
