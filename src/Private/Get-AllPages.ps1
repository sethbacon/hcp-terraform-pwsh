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

    do {
        $response = ConvertFrom-ApiAnswer (Invoke-RestMethod -Uri $currentUri -Headers $Headers -Authentication Bearer -Token $Token)
        $allResults += $response.data
        if ($response.included) { $included += $response.included }
        $currentUri = $response.links.next
    } while ($currentUri)

    $result = @{
        data = $allResults
        meta = $response.meta
    }
    if ($included) { $result['included'] = @($included | Sort-Object type, id -Unique) }
    return $result
}
