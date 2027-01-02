<#
.SYNOPSIS
    Handles pagination for API responses
.DESCRIPTION
    Processes paginated API responses and returns all results
#>
function Get-AllPages {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Uri,
        [hashtable]$Headers,
        [System.Security.SecureString]$Token
    )

    $allResults = @()
    $included = @()
    $currentUri = $Uri
    $page = 1

    do {
        $response = ConvertFrom-ApiAnswer (Invoke-RestMethod -Uri $currentUri -Headers $Headers -Authentication Bearer -Token $Token)
        $allResults += $response.data
        if ($response.included) { $included += $response.included }
        $currentUri = $response.links.next

        # Some lists have no link to the next page, only the number of pages.
        $paging = if ($response.meta.pagination) { $response.meta.pagination } else { $response.meta }
        $next = $paging.'current-page' + 1
        if (-not $currentUri -and $next -gt $page -and $next -le $paging.'total-pages') {
            $page = $next
            $currentUri = ($Uri -replace '(?<=[?&])page(\[|%5B)number(\]|%5D)=\d*&?').TrimEnd('?', '&')
            $currentUri += "$(if ($currentUri.Contains('?')) { '&' } else { '?' })page%5Bnumber%5D=$page"
        }
    } while ($currentUri)

    $result = @{
        data = $allResults
        meta = $response.meta
    }
    if ($included) { $result['included'] = @($included | Sort-Object type, id -Unique) }
    return $result
}
