<#
.SYNOPSIS
    Lists team tokens for an organization
.DESCRIPTION
    Retrieves team tokens for a specified organization
.PARAMETER Organization
    The organization name
.PARAMETER Search
    Only list tokens of teams with this text in their name
.PARAMETER Status
    Only list tokens with one of these states
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcOrganizationTeamToken -Organization "my-org"
.EXAMPLE
    Get-TfcOrganizationTeamToken -Organization "my-org" -Status expired, expiring_in_7_days -AllPages
.OUTPUTS
    PSCustomObject representing the team tokens
#>
function Get-TfcOrganizationTeamToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [ValidateSet('active', 'expiring_in_7_days', 'expiring_in_30_days', 'expired', 'no_expiration')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [ValidateSet('team-name', '-team-name', 'created-by', '-created-by', 'expired-at', '-expired-at', 'last-used-at', '-last-used-at')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Getting team tokens for organization: $Organization"
    # The documentation says filter[status], which the service ignores.
    $uri = "/organizations/$Organization/team-tokens" + (ConvertTo-FilterQuery ([ordered]@{
        'q'                     = $Search
        'filter[expiry_status]' = $Status
        'sort'                  = $Sort
    }))
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
