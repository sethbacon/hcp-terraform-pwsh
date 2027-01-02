<#
.SYNOPSIS
    Lists the repositories of a GitHub App installation
.DESCRIPTION
    Retrieves the repositories that an organization can use through a GitHub App installation.
.PARAMETER OrganizationName
    The organization name
.PARAMETER InstallationId
    The ID of the GitHub App installation (format: ghain-xxxxx). Get-TfcGitHubAppInstallation lists them
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcGitHubAppRepository -OrganizationName "my-org" -InstallationId "ghain-123" -AllPages
#>
function Get-TfcGitHubAppRepository {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$InstallationId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/organizations/$OrganizationName/github-app-installations/$InstallationId/repos" -AllPages:$AllPages
}
