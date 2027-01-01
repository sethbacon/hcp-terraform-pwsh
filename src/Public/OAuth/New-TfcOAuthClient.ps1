<#
.SYNOPSIS
    Creates a new OAuth client
.DESCRIPTION
    Connects an organization to a Git provider, with an access token (OAuthTokenString) or with the key and secret of an OAuth
    application.
.PARAMETER Organization
    The organization name to create the OAuth client in
.PARAMETER ServiceProvider
    The Git provider. Use ado_services for Azure DevOps Services and ado_server for Azure DevOps Server, and github for every
    organization on github.com
.PARAMETER HttpUrl
    The HTTP URL of the VCS provider
.PARAMETER ApiUrl
    The API URL of the VCS provider
.PARAMETER Key
    OAuth application key/client ID
.PARAMETER Secret
    OAuth application secret
.PARAMETER Name
    Optional display name for the OAuth client
.PARAMETER OAuthTokenString
    The access token of the Git provider (a personal access token). With it, no OAuth application is needed
.PARAMETER PrivateKey
    The SSH private key of the account in Azure DevOps Server, which needs one
.PARAMETER RsaPublicKey
    The SSH public key of the application link in Bitbucket Data Center. The private key goes into Secret
.PARAMETER AdoOrganizationName
    The name of the Azure DevOps organization, for a token that is limited to one organization
.PARAMETER ProjectIds
    Make the client available to these projects only. Without it, the whole organization can use the client
.PARAMETER AgentPoolId
    The agent pool that connects to a Git provider in a private network
.EXAMPLE
    New-TfcOAuthClient -Organization "my-org" -ServiceProvider "github" -HttpUrl "https://github.com" -ApiUrl "https://api.github.com" -Key "clientid" -Secret "secret"
.EXAMPLE
    New-TfcOAuthClient -Organization "my-org" -ServiceProvider "ado_services" -HttpUrl "https://dev.azure.com" -ApiUrl "https://dev.azure.com" -OAuthTokenString $token -ProjectIds "prj-123"
.OUTPUTS
    PSCustomObject representing the created OAuth client
#>
function New-TfcOAuthClient {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [ValidateSet('github', 'github_enterprise', 'gitlab_hosted', 'gitlab_community_edition', 'gitlab_enterprise_edition',
                     'bitbucket_hosted', 'bitbucket_server', 'bitbucket_data_center', 'ado_server', 'ado_services')]
        [string]$ServiceProvider,

        [Parameter(Mandatory = $true)]
        [string]$HttpUrl,

        [Parameter(Mandatory = $true)]
        [string]$ApiUrl,

        [Parameter(Mandatory = $false)]
        [string]$Key,

        [Parameter(Mandatory = $false)]
        [string]$Secret,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$OAuthTokenString,

        [Parameter(Mandatory = $false)]
        [string]$PrivateKey,

        [Parameter(Mandatory = $false)]
        [string]$RsaPublicKey,

        [Parameter(Mandatory = $false)]
        [string]$AdoOrganizationName,

        [Parameter(Mandatory = $false)]
        [string[]]$ProjectIds,

        [Parameter(Mandatory = $false)]
        [string]$AgentPoolId
    )

    if ($PSCmdlet.ShouldProcess("Organization $Organization", "Create OAuth client for $ServiceProvider")) {
        $attributes = @{
            'service-provider' = $ServiceProvider
            'http-url' = $HttpUrl
            'api-url' = $ApiUrl
        }

        if ($Key) { $attributes['key'] = $Key }
        if ($Secret) { $attributes['secret'] = $Secret }
        if ($Name) { $attributes['name'] = $Name }
        if ($OAuthTokenString) { $attributes['oauth-token-string'] = $OAuthTokenString }
        if ($PrivateKey) { $attributes['private-key'] = $PrivateKey }
        if ($RsaPublicKey) { $attributes['rsa-public-key'] = $RsaPublicKey }
        if ($AdoOrganizationName) { $attributes['ado-org-name'] = $AdoOrganizationName }
        if ($ProjectIds) { $attributes['organization-scoped'] = $false }

        $data = @{
            type = 'oauth-clients'
            attributes = $attributes
        }
        if ($AgentPoolId) { $data.relationships = @{ 'agent-pool' = @{ data = @{ type = 'agent-pools'; id = $AgentPoolId } } } }
        $body = @{ data = $data } | ConvertTo-Json -Depth 10

        Write-Verbose "Creating OAuth client for $ServiceProvider in organization $Organization"
        $client = Invoke-TfcApi -Uri "/organizations/$Organization/oauth-clients" -Method POST -Body $body
        if (-not $ProjectIds) { return $client }

        # HCP Terraform ignores projects in the request that creates a client.
        $id = $client.data.id
        $body = @{
            data = @{
                type = 'oauth-clients'
                id = $id
                relationships = @{ projects = @{ data = @($ProjectIds | ForEach-Object { @{ type = 'projects'; id = $_ } }) } }
            }
        } | ConvertTo-Json -Depth 10
        try {
            return Invoke-TfcApi -Uri "/oauth-clients/$id" -Method PATCH -Body $body
        }
        catch {
            throw "The OAuth client $id was created, but not added to the projects: $($_.Exception.Message)"
        }
    }
}
