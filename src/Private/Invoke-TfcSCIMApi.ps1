<#
.SYNOPSIS
    Reads what an identity provider has sent with SCIM
.DESCRIPTION
    These addresses are for identity providers and accept only a token of theirs. So TFE_TOKEN is never sent to them, and
    TFE_SCIM_TOKEN, which can change users and groups, goes nowhere else.
#>
function Invoke-TfcSCIMApi {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingConvertToSecureStringWithPlainText', '', Justification = 'Tokens from environment variables are inherently plaintext')]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Uri,

        # HCP Terraform has one configuration for each organization, Terraform Enterprise has one for the whole server
        [Parameter(Mandatory = $false)]
        [string]$SCIMConfigurationId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcServer
    $server = [uri]$script:TfcApiBaseUri
    if (-not $SCIMConfigurationId -and $server.Host -like '*.terraform.io') {
        throw 'HCP Terraform needs -SCIMConfigurationId. Get-TfcSCIMConfiguration shows the ID'
    }
    if (-not $env:TFE_SCIM_TOKEN) {
        throw 'This needs a SCIM token. Create one with New-TfcSCIMToken, or with New-TfcAdminSCIMToken for Terraform Enterprise, and set the TFE_SCIM_TOKEN environment variable'
    }

    $address = "$($server.Scheme)://$($server.Authority)/scim/v2$(if ($SCIMConfigurationId) { "/$SCIMConfigurationId" })$Uri"
    $params = @{ Authentication = 'Bearer'; Token = ConvertTo-SecureString $env:TFE_SCIM_TOKEN -AsPlainText -Force }
    try {
        if (-not $AllPages) { return Invoke-RestMethod -Uri $address @params }

        $address += "$(if ($Uri.Contains('?')) { '&' } else { '?' })count=200&startIndex="
        $all = @()
        do {
            $answer = Invoke-RestMethod -Uri "$address$($all.Count + 1)" @params
            $all += @($answer.Resources | Where-Object { $_ })
        } while ($answer.Resources -and $all.Count -lt $answer.totalResults)
        return [pscustomobject]@{ totalResults = $answer.totalResults; Resources = $all }
    }
    catch {
        $status = $_.Exception.Response.StatusCode
        throw "API call failed: $(Get-ApiErrorMessage -ErrorRecord $_)$(if ($status) { " (HTTP $status)" })"
    }
}
