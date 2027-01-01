<#
.SYNOPSIS
    Gets team project access details
.DESCRIPTION
    Retrieves details of a specific team-project access relationship by its ID
.PARAMETER TeamProjectId
    The team project relationship ID
.EXAMPLE
    Get-TfcProjectTeamAccessDetails -TeamProjectId "tprj-abc123"
#>
function Get-TfcProjectTeamAccessDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamProjectId
    )

    Initialize-TfcConnection

    Write-Verbose "Getting team project access details: $TeamProjectId"
    return Invoke-TfcApi -Uri "/team-projects/$TeamProjectId" -Method GET
}
