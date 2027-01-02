<#
.SYNOPSIS
    Lists the OAuth tokens of an OAuth client or an organization
.DESCRIPTION
    Retrieves the OAuth tokens of one OAuth client, or of all OAuth clients of an organization
.PARAMETER OAuthClientId
    The ID of the OAuth client (format: oc-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Organization
    The organization name, to list the tokens of all its OAuth clients
.PARAMETER Provider
    Only list the tokens for this VCS provider, for example github
.EXAMPLE
    Get-TfcOAuthToken -OAuthClientId oc-abc123
.EXAMPLE
    Get-TfcOAuthToken -Organization "my-org" -Provider github
#>
function Get-TfcOAuthToken {
    [CmdletBinding(DefaultParameterSetName = 'Client')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Client')]
        [string]$OAuthClientId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $true, ParameterSetName = 'Organization')]
        [string]$Organization,

        [Parameter(Mandatory = $false, ParameterSetName = 'Organization')]
        [string]$Provider
    )

    Initialize-TfcConnection
    if ($Organization) {
        $query = ConvertTo-FilterQuery @{ 'filter[provider]' = $Provider }
        return Invoke-TfcApi -Uri "/organizations/$Organization/oauth-tokens$query" -AllPages:$AllPages
    }

    Write-Verbose "Getting OAuth tokens for client: $OAuthClientId"
    return Invoke-TfcApi -Uri "/oauth-clients/$OAuthClientId/oauth-tokens" -Method GET -AllPages:$AllPages
}
