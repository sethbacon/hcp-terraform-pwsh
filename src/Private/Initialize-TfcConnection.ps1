<#
.SYNOPSIS
    Initializes the Terraform Cloud API connection
.DESCRIPTION
    Finds out the server and the token that belongs to it
#>
function Initialize-TfcConnection {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingConvertToSecureStringWithPlainText', '', Justification = 'Tokens from environment variables and credential files are inherently plaintext')]
    [CmdletBinding()]
    param()

    Initialize-TfcServer

    # Another TFE_TOKEN, or none any more, means another login.
    if ($env:TFE_TOKEN -cne $script:TfcTokenVariable) {
        $script:TfcToken = $null
        $script:TfcTokenVariable = $env:TFE_TOKEN
    }

    if (-not $script:TfcToken) {
        $server = ([uri]$script:TfcApiBaseUri).Authority

        # Check for token in environment variables
        if ($env:TFE_TOKEN) {
            $script:TfcToken = ConvertTo-SecureString $env:TFE_TOKEN -AsPlainText -Force
            Write-Verbose "Using TFE_TOKEN environment variable"
        }
        elseif (Test-Path ~/.terraform.d/credentials.tfrc.json) {
            try {
                $credentials = Get-Content ~/.terraform.d/credentials.tfrc.json | ConvertFrom-Json
                $token = $credentials.credentials.$server.token
            }
            catch {
                throw "Failed to read token from ~/.terraform.d/credentials.tfrc.json: $($_.Exception.Message)"
            }
            if (-not $token) {
                throw "No token for $server found in ~/.terraform.d/credentials.tfrc.json. Please set TFE_TOKEN environment variable or run 'terraform login $server'"
            }
            $script:TfcToken = ConvertTo-SecureString $token -AsPlainText -Force
            Write-Verbose "Using token from ~/.terraform.d/credentials.tfrc.json"
        }
        else {
            throw "No Terraform Cloud token found. Please set TFE_TOKEN environment variable or configure ~/.terraform.d/credentials.tfrc.json"
        }
    }
}
