<#
.SYNOPSIS
    Checks whether a VCS connection can read a repository
.DESCRIPTION
    Asks the VCS provider for a repository. The attribute exists of the answer says whether it is there and can be read.
.PARAMETER Organization
    The organization name
.PARAMETER OAuthTokenId
    The ID of the OAuth token (format: ot-xxxxx). Get-TfcOAuthToken lists them
.PARAMETER Repository
    The repository, for example my-github-org/my-repo
.EXAMPLE
    (Get-TfcVcsRepository -Organization "my-org" -OAuthTokenId "ot-123" -Repository "my-github-org/my-repo").data.attributes.exists
#>
function Get-TfcVcsRepository {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$OAuthTokenId,

        [Parameter(Mandatory = $true)]
        [string]$Repository
    )

    $query = ConvertTo-FilterQuery ([ordered]@{ 'oauth_token_id' = $OAuthTokenId; identifier = $Repository })
    return Invoke-TfcApi -Uri "/organizations/$Organization/vcs/repo$query"
}
