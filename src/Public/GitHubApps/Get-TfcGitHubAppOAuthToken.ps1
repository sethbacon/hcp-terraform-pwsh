<#
.SYNOPSIS
    Lists the GitHub App tokens of a user
.DESCRIPTION
    Retrieves the connections between a user and GitHub Apps. The answer does not have the tokens themselves.
.PARAMETER UserId
    The ID of the user (format: user-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcGitHubAppOAuthToken -UserId (Get-TfcAccount).data.id
#>
function Get-TfcGitHubAppOAuthToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UserId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/users/$UserId/github-app-oauth-tokens" -AllPages:$AllPages
}
