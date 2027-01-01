<#
.SYNOPSIS
    Updates an OAuth client
.DESCRIPTION
    Updates an existing OAuth client configuration in Terraform Cloud
.PARAMETER OAuthClientId
    The ID of the OAuth client to update
.PARAMETER Name
    New display name for the OAuth client
.PARAMETER Key
    New OAuth application key/client ID
.PARAMETER Secret
    New OAuth application secret
.PARAMETER OAuthTokenString
    New access token of the Git provider. HCP Terraform uses it from the next run on
.PARAMETER RsaPublicKey
    The SSH public key of the application link in Bitbucket Data Center. The private key goes into Secret
.PARAMETER AdoOrganizationName
    The name of the Azure DevOps organization, for a token that is limited to one organization
.PARAMETER OrganizationScoped
    $true makes the client available to the whole organization, $false only to the projects of Add-TfcOAuthClientProject
.EXAMPLE
    Update-TfcOAuthClient -OAuthClientId "oc-123" -Name "Updated GitHub Connection"
.EXAMPLE
    Update-TfcOAuthClient -OAuthClientId "oc-123" -Key "new-key" -Secret "new-secret"
.EXAMPLE
    Update-TfcOAuthClient -OAuthClientId "oc-123" -OAuthTokenString $newToken
.OUTPUTS
    PSCustomObject representing the updated OAuth client
#>
function Update-TfcOAuthClient {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OAuthClientId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Key,

        [Parameter(Mandatory = $false)]
        [string]$Secret,

        [Parameter(Mandatory = $false)]
        [string]$OAuthTokenString,

        [Parameter(Mandatory = $false)]
        [string]$RsaPublicKey,

        [Parameter(Mandatory = $false)]
        [string]$AdoOrganizationName,

        [Parameter(Mandatory = $false)]
        [bool]$OrganizationScoped
    )

    if ($PSCmdlet.ShouldProcess("OAuth Client $OAuthClientId", "Update OAuth client")) {
        $attributes = @{}

        if ($PSBoundParameters.ContainsKey('Name')) { $attributes['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Key')) { $attributes['key'] = $Key }
        if ($PSBoundParameters.ContainsKey('Secret')) { $attributes['secret'] = $Secret }
        if ($PSBoundParameters.ContainsKey('OAuthTokenString')) { $attributes['oauth-token-string'] = $OAuthTokenString }
        if ($PSBoundParameters.ContainsKey('RsaPublicKey')) { $attributes['rsa-public-key'] = $RsaPublicKey }
        if ($PSBoundParameters.ContainsKey('AdoOrganizationName')) { $attributes['ado-org-name'] = $AdoOrganizationName }
        if ($PSBoundParameters.ContainsKey('OrganizationScoped')) { $attributes['organization-scoped'] = $OrganizationScoped }

        $body = @{
            data = @{
                type = 'oauth-clients'
                id = $OAuthClientId
                attributes = $attributes
            }
        } | ConvertTo-Json -Depth 10

        Write-Verbose "Updating OAuth client: $OAuthClientId"
        return Invoke-TfcApi -Uri "/oauth-clients/$OAuthClientId" -Method PATCH -Body $body
    }
}
