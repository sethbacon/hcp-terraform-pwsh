<#
.SYNOPSIS
    Finds out which server the requests go to
.DESCRIPTION
    Reads TFE_ADDRESS, or TFE_HOSTNAME if that is not set, and TFE_SSL_SKIP_VERIFY. Without them it is HCP Terraform. Every function
    that sends a request calls this first, most of them through Initialize-TfcConnection.
#>
function Initialize-TfcServer {
    [CmdletBinding()]
    param()

    $variable, $address = if ($env:TFE_ADDRESS) { 'TFE_ADDRESS', $env:TFE_ADDRESS }
    elseif ($env:TFE_HOSTNAME) { 'TFE_HOSTNAME', $env:TFE_HOSTNAME }
    else { '', 'https://app.terraform.io' }

    if ($address -notmatch '://') { $address = "https://$address" }
    $address = $address -replace '(/api/v2)?/*$'
    if ($address -notmatch '^https?://[^/?#@\s]+$') {
        throw "$variable is not the address of a server, such as https://tfe.example.com"
    }

    $server = [uri]$address
    $encrypted = $server.Scheme -eq 'https'
    if (-not $encrypted -and -not $server.IsLoopback) {
        throw "$variable would send your token to $($server.Host) without encryption. Use https, http works only for a server on this computer."
    }

    # A token belongs to one server, so another server needs a new look for it.
    $baseUri = "$($server.Scheme)://$($server.Authority)/api/v2"
    if ($baseUri -ne $script:TfcApiBaseUri) {
        Write-Verbose "Using the server $($server.Authority)"
        $script:TfcApiBaseUri = $baseUri
        $script:TfcToken = $null
    }

    # These defaults are only for the web requests of this module.
    $script:PSDefaultParameterValues = @{}
    foreach ($command in 'Invoke-RestMethod', 'Invoke-WebRequest') {
        if (-not $encrypted) { $script:PSDefaultParameterValues["${command}:AllowUnencryptedAuthentication"] = $true }
        if ($env:TFE_SSL_SKIP_VERIFY -in '1', 't', 'true') { $script:PSDefaultParameterValues["${command}:SkipCertificateCheck"] = $true }
    }
}
