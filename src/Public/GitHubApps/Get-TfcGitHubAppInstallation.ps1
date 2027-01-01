<#
.SYNOPSIS
    List GitHub App installations
.DESCRIPTION
    Retrieves the GitHub App installations of an organization. Without an organization it retrieves those that you can
    use in GitHub, for which HCP Terraform needs a user token.
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER Name
    Only the installation of this GitHub organization or user
.PARAMETER GitHubInstallationId
    Only the installation with this number in GitHub. This is not the ID that HCP Terraform uses (ghain-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcGitHubAppInstallation -OrganizationName my-org
.EXAMPLE
    Get-TfcGitHubAppInstallation -Name "octouser"
#>
function Get-TfcGitHubAppInstallation {
    [CmdletBinding(DefaultParameterSetName = 'User')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Organization')]
        [string]$OrganizationName,

        [Parameter(Mandatory = $false, ParameterSetName = 'User')]
        [string]$Name,

        [Parameter(Mandatory = $false, ParameterSetName = 'User')]
        [long]$GitHubInstallationId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcConnection
    if ($OrganizationName) {
        Write-Verbose "Getting GitHub App installations for organization: $OrganizationName"
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/github-app-installations" -Method GET -AllPages:$AllPages
    }

    $filters = @()
    if ($Name) { $filters += "filter%5Bname%5D=$([uri]::EscapeDataString($Name))" }
    if ($GitHubInstallationId) { $filters += "filter%5Binstallation_id%5D=$GitHubInstallationId" }
    $uri = '/github-app/installations'
    if ($filters) { $uri += "?$($filters -join '&')" }

    Write-Verbose "Getting GitHub App installations of the user"
    return Invoke-TfcApi -Uri $uri -Method GET -AllPages:$AllPages
}
