function Get-TfcProjectTeamAccess {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectId
    )

    Initialize-TfcConnection

    Write-Verbose "Listing team access for project: $ProjectId"
    return Invoke-TfcApi -Uri "/team-projects?filter%5Bproject%5D%5Bid%5D=$ProjectId" -Method GET
}
