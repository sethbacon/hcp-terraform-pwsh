<#
.SYNOPSIS
    Get Terraform Cloud IP ranges
.DESCRIPTION
    Retrieves the IP ranges used by Terraform Cloud for network configuration
.EXAMPLE
    Get-TfcIPRange
#>
function Get-TfcIPRange {
    [CmdletBinding()]
    param()

    Initialize-TfcConnection
    Write-Verbose "Getting Terraform Cloud IP ranges"
    # The only endpoint that is outside /api/v2 and in no registry API.
    $baseUrl = $script:TfcApiBaseUri -replace '/api/v2', ''
    return Invoke-TfcApi -Uri "$baseUrl/api/meta/ip-ranges" -Method GET
}
