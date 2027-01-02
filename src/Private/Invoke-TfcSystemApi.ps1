<#
.SYNOPSIS
    Sends a request to the system API of Terraform Enterprise
.DESCRIPTION
    The system API is about the server itself and not about the organizations in it. It has an address and a token of its own: TFE_TOKEN
    is never sent to it, and TFE_SYSTEM_TOKEN never goes to the other API.
#>
function Invoke-TfcSystemApi {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingConvertToSecureStringWithPlainText', '', Justification = 'Tokens from environment variables are inherently plaintext')]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Uri,

        [Parameter(Mandatory = $false)]
        [ValidateSet('GET', 'POST', 'DELETE')]
        [string]$Method = 'GET',

        [Parameter(Mandatory = $false)]
        [string]$Body,

        [Parameter(Mandatory = $false)]
        [string]$OutputPath,

        # Send the request to the address of the other API, which answers it without a token
        [Parameter(Mandatory = $false)]
        [switch]$WithoutToken
    )

    Initialize-TfcServer
    if (-not ($env:TFE_ADDRESS -or $env:TFE_HOSTNAME -or ($env:TFE_SYSTEM_ADDRESS -and -not $WithoutToken))) {
        throw 'Only Terraform Enterprise has a system API. Please set the TFE_ADDRESS environment variable to the address of your server'
    }

    $application = [uri]$script:TfcApiBaseUri
    $server = if ($WithoutToken) { "$($application.Scheme)://$($application.Authority)" }
    elseif ($env:TFE_SYSTEM_ADDRESS) { ConvertTo-ServerUri -Variable 'TFE_SYSTEM_ADDRESS' -Address $env:TFE_SYSTEM_ADDRESS -Suffix '/api/v1' -Path '/platform/admin' }
    else { "https://$($application.Host):8443" }

    $params = @{
        Uri     = "$("$server".TrimEnd('/'))/api/v1$Uri"
        Method  = $Method
        Headers = $script:TfcHeaders
    }
    if ($Body) { $params['Body'] = $Body }
    if ($OutputPath) { $params['OutFile'] = $OutputPath }
    if (-not $WithoutToken) {
        if (-not $env:TFE_SYSTEM_TOKEN) {
            throw "The system API needs a token of its own. Create one on the server with 'tfectl admin api-token generate' and set the TFE_SYSTEM_TOKEN environment variable"
        }
        $params['Authentication'] = 'Bearer'
        $params['Token'] = ConvertTo-SecureString $env:TFE_SYSTEM_TOKEN -AsPlainText -Force
        $params['AllowUnencryptedAuthentication'] = "$server".StartsWith('http://')
    }

    try {
        return ConvertFrom-ApiAnswer (Invoke-RestMethod @params)
    }
    catch {
        $status = $_.Exception.Response.StatusCode
        # A server that is not ready says so with this status and with the same answer as a server that is ready.
        if ($status -eq 503) {
            $answer = try { ConvertFrom-Json "$($_.ErrorDetails.Message)" } catch { $null }
            if ($answer -and -not ($answer | Where-Object errors)) { return $answer }
        }
        throw "API call failed: $(Get-ApiErrorMessage -ErrorRecord $_)$(if ($status) { " (HTTP $status)" })"
    }
}
