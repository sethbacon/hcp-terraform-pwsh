<#
.SYNOPSIS
    Lists the Azure DevOps organizations of a VCS connection
.DESCRIPTION
    Retrieves the organizations at the VCS provider that an OAuth token can read. Only connections to Azure DevOps have them.
.PARAMETER OAuthTokenId
    The ID of the OAuth token (format: ot-xxxxx). Get-TfcOAuthToken lists them
.EXAMPLE
    Get-TfcOAuthTokenVcsOrganization -OAuthTokenId "ot-123"
#>
function Get-TfcOAuthTokenVcsOrganization {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OAuthTokenId
    )

    return Invoke-TfcApi -Uri "/oauth-tokens/$OAuthTokenId/vcs-organizations"
}
