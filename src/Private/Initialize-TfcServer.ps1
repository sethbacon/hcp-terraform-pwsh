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
    else { 'The default', 'https://app.terraform.io' }

    $server = ConvertTo-ServerUri -Variable $variable -Address $address -Suffix '/api/v2'

    # A token belongs to one server, so another server needs a new look for it.
    $baseUri = "$($server.Scheme)://$($server.Authority)/api/v2"
    if ($baseUri -ne $script:TfcApiBaseUri) {
        Write-Verbose "Using the server $($server.Authority)"
        $script:TfcApiBaseUri = $baseUri
        $script:TfcToken = $null
    }

    foreach ($command in 'Invoke-RestMethod', 'Invoke-WebRequest') {
        $script:PSDefaultParameterValues["${command}:AllowUnencryptedAuthentication"] = $server.Scheme -ne 'https'
        $script:PSDefaultParameterValues["${command}:SkipCertificateCheck"] = $env:TFE_SSL_SKIP_VERIFY -in '1', 't', 'true'
    }
}
