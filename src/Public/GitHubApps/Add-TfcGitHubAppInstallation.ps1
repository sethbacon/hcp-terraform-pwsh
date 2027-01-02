<#
.SYNOPSIS
    Links a GitHub App installation to an organization
.DESCRIPTION
    Lets an organization use a GitHub App installation, so that its workspaces and modules can use the repositories.
.PARAMETER OrganizationName
    The organization name
.PARAMETER InstallationId
    The ID of the GitHub App installation (format: ghain-xxxxx). Get-TfcGitHubAppInstallation lists them
.EXAMPLE
    Add-TfcGitHubAppInstallation -OrganizationName "my-org" -InstallationId "ghain-123"
#>
function Add-TfcGitHubAppInstallation {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$InstallationId
    )

    if ($PSCmdlet.ShouldProcess("Organization: $OrganizationName", "Link GitHub App installation $InstallationId")) {
        Invoke-TfcApi -Uri "/organizations/$OrganizationName/github-app-installations/$InstallationId/link-account" -Method POST | Out-Null
        return $true
    }
}
