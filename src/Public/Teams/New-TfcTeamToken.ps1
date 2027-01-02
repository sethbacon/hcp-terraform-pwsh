<#
.SYNOPSIS
    Creates a team token
.DESCRIPTION
    Generates an API token for a team. A team can have several tokens, each with its own description. Without -Description, the new
    token replaces the token of the team that has no description.
.PARAMETER TeamId
    The team ID
.PARAMETER ExpiredAt
    Optional expiration date (RFC3339 format)
.PARAMETER Description
    What the token is for. No other token of the team may have the same description
.EXAMPLE
    New-TfcTeamToken -TeamId "team-abc123"
.EXAMPLE
    New-TfcTeamToken -TeamId "team-abc123" -Description "deployment" -ExpiredAt "2027-12-31T00:00:00Z"
.OUTPUTS
    PSCustomObject representing the created token (includes token value)
#>
function New-TfcTeamToken {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamId,

        [Parameter(Mandatory = $false)]
        [string]$ExpiredAt,

        [Parameter(Mandatory = $false)]
        [string]$Description
    )

    $attributes = @{}
    if ($ExpiredAt) {
        $attributes['expired-at'] = $ExpiredAt
    }
    if ($Description) {
        $attributes['description'] = $Description
    }

    $body = @{
        data = @{
            type = "authentication-tokens"
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Team: $TeamId", "Create team token")) {
        Write-Verbose "Creating team token for team: $TeamId"
        $result = Invoke-TfcApi -Uri "/teams/$TeamId/authentication-token$(if ($Description) { 's' })" -Method POST -Body $body

        Write-Warning "Save the token value from the response - it will not be shown again!"
        return $result
    }
}
