<#
.SYNOPSIS
    Lists the directories of a repository
.DESCRIPTION
    Retrieves the directories of a repository through a VCS connection, for example to choose the working directory of a workspace.
    Files are not in the list.
.PARAMETER Organization
    The organization name
.PARAMETER OAuthTokenId
    The ID of the OAuth token (format: ot-xxxxx). Get-TfcOAuthToken lists them
.PARAMETER Repository
    The repository, for example my-github-org/my-repo
.PARAMETER Branch
    The branch, tag or commit. Without it, the default branch is used
.EXAMPLE
    Get-TfcVcsRepositoryDirectory -Organization "my-org" -OAuthTokenId "ot-123" -Repository "my-github-org/my-repo" -Branch "main"
#>
function Get-TfcVcsRepositoryDirectory {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$OAuthTokenId,

        [Parameter(Mandatory = $true)]
        [string]$Repository,

        [Parameter(Mandatory = $false)]
        [string]$Branch
    )

    $query = ConvertTo-FilterQuery ([ordered]@{ 'oauth_token_id' = $OAuthTokenId; identifier = $Repository; branch = $Branch })
    return Invoke-TfcApi -Uri "/organizations/$Organization/vcs/tree$query"
}
