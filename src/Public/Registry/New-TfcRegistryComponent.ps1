<#
.SYNOPSIS
    Publishes a Stack component configuration in the registry
.DESCRIPTION
    Creates a component configuration, either from a repository or for your own uploads:
    - With a repository, each tag with a version number becomes a version.
    - Without one, create the versions with New-TfcRegistryComponentVersion.
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The name of the component configuration. With a repository, its name is the default
.PARAMETER VcsRepoIdentifier
    The repository, for example my-org/eks-cluster
.PARAMETER OAuthTokenId
    The ID of the OAuth token of the VCS connection (format: ot-xxxxx)
.PARAMETER GitHubAppInstallationId
    The ID of the GitHub App installation, in place of an OAuth token (format: ghain-xxxxx)
.PARAMETER SourceDirectory
    The folder of the component configuration in the repository
.PARAMETER TagPrefix
    Only use tags of the repository that start with this text
.EXAMPLE
    New-TfcRegistryComponent -Organization "my-org" -Name "eks-cluster"
.EXAMPLE
    New-TfcRegistryComponent -Organization "my-org" -VcsRepoIdentifier "my-org/eks-cluster" -OAuthTokenId "ot-123"
#>
function New-TfcRegistryComponent {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium', DefaultParameterSetName = 'Upload')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true, ParameterSetName = 'Upload')]
        [Parameter(Mandatory = $false, ParameterSetName = 'OAuth')]
        [Parameter(Mandatory = $false, ParameterSetName = 'GitHubApp')]
        [string]$Name,

        [Parameter(Mandatory = $true, ParameterSetName = 'OAuth')]
        [Parameter(Mandatory = $true, ParameterSetName = 'GitHubApp')]
        [string]$VcsRepoIdentifier,

        [Parameter(Mandatory = $true, ParameterSetName = 'OAuth')]
        [string]$OAuthTokenId,

        [Parameter(Mandatory = $true, ParameterSetName = 'GitHubApp')]
        [string]$GitHubAppInstallationId,

        [Parameter(Mandatory = $false, ParameterSetName = 'OAuth')]
        [Parameter(Mandatory = $false, ParameterSetName = 'GitHubApp')]
        [string]$SourceDirectory,

        [Parameter(Mandatory = $false, ParameterSetName = 'OAuth')]
        [Parameter(Mandatory = $false, ParameterSetName = 'GitHubApp')]
        [string]$TagPrefix
    )

    $attributes = @{}
    if ($Name) { $attributes.name = $Name }
    if ($VcsRepoIdentifier) {
        $repository = @{ identifier = $VcsRepoIdentifier; display_identifier = $VcsRepoIdentifier }
        if ($OAuthTokenId) { $repository.'oauth-token-id' = $OAuthTokenId }
        if ($GitHubAppInstallationId) { $repository.'github-app-installation-id' = $GitHubAppInstallationId }
        if ($SourceDirectory) { $repository.'source-directory' = $SourceDirectory }
        if ($TagPrefix) { $repository.'tag-prefix' = $TagPrefix }
        $attributes.'vcs-repo' = $repository
    }
    $body = @{ data = @{ type = 'registry-components'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    $label = if ($Name) { $Name } else { $VcsRepoIdentifier }
    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create component configuration: $label")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/registry-components" -Method POST -Body $body
    }
}
