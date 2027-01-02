<#
.SYNOPSIS
    Lists the tokens of all users
.DESCRIPTION
    Shows the API tokens of all users of Terraform Enterprise, with their descriptions, when they were used and when they expire.
    The tokens themselves are not in the list. Only for site administrators of Terraform Enterprise.
.PARAMETER ExpiryStatus
    Only tokens with one of these statuses
.PARAMETER Sort
    Sort by expired-at or last-used-at. A minus sign in front reverses the order
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAdminUserToken -ExpiryStatus no_expiration -Sort last-used-at -AllPages
#>
function Get-TfcAdminUserToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [ValidateSet('active', 'expiring_in_7_days', 'expiring_in_30_days', 'expired', 'no_expiration')]
        [string[]]$ExpiryStatus,

        [Parameter(Mandatory = $false)]
        [ValidateSet('expired-at', '-expired-at', 'last-used-at', '-last-used-at')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $query = ConvertTo-FilterQuery ([ordered]@{ 'filter[expiry_status]' = $ExpiryStatus; sort = $Sort })
    return Invoke-TfcApi -Uri "/admin/user-tokens$query" -AllPages:$AllPages
}
