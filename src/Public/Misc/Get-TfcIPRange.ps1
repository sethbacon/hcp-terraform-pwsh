<#
.SYNOPSIS
    Get HCP Terraform IP ranges
.DESCRIPTION
    Retrieves the IP ranges used by HCP Terraform for network configuration
.EXAMPLE
    Get-TfcIPRange
#>
function Get-TfcIPRange {
    [CmdletBinding()]
    param()

    Initialize-TfcConnection
    Write-Verbose "Getting HCP Terraform IP ranges"
    # The only endpoint that is outside /api/v2 and in no registry API.
    $baseUrl = $script:TfcApiBaseUri -replace '/api/v2', ''
    return Invoke-TfcApi -Uri "$baseUrl/api/meta/ip-ranges" -Method GET
}
