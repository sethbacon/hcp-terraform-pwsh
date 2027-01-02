<#
.SYNOPSIS
    Creates a registry module
.DESCRIPTION
    Creates a module in the registry of an organization:
    - From a repository. Each tag with a version number becomes a version.
    - Without a repository. Create its versions with New-TfcRegistryModuleVersion.
    - From the public registry. With Namespace, the public module appears in the registry of the organization.
.PARAMETER Organization
    The organization name
.PARAMETER VcsRepoIdentifier
    The VCS repository identifier (e.g., "org/repo")
.PARAMETER OAuthTokenId
    The OAuth token ID for VCS authentication
.PARAMETER Name
    The name of a module without a repository, or of a public module
.PARAMETER Provider
    The provider of a module without a repository, or of a public module, for example aws
.PARAMETER Namespace
    The namespace of a public module, for example terraform-aws-modules
.PARAMETER Branch
    The branch to publish versions from. Without it, every tag with a version number becomes a version
.PARAMETER InitialVersion
    The number of the first version from a branch
.PARAMETER TestConfig
    The tests of the module, a hashtable with the keys of the API, such as @{ "tests-enabled" = $true }. They need -Branch
.PARAMETER NoCode
    Whether people can create workspaces from the module without writing code
.EXAMPLE
    New-TfcRegistryModule -Organization "my-org" -VcsRepoIdentifier "myorg/terraform-aws-vpc" -OAuthTokenId "ot-abc123"
.EXAMPLE
    New-TfcRegistryModule -Organization "my-org" -Name "vpc" -Provider "aws"
.EXAMPLE
    New-TfcRegistryModule -Organization "my-org" -Name "vpc" -Provider "aws" -Namespace "terraform-aws-modules"
.OUTPUTS
    PSCustomObject representing the created registry module
#>
function New-TfcRegistryModule {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low', DefaultParameterSetName = 'Vcs')]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [string]$Organization,

        [Parameter(Mandatory = $true, Position = 1, ParameterSetName = 'Vcs')]
        [string]$VcsRepoIdentifier,

        [Parameter(Mandatory = $true, Position = 2, ParameterSetName = 'Vcs')]
        [string]$OAuthTokenId,

        [Parameter(Mandatory = $true, ParameterSetName = 'NoVcs')]
        [string]$Name,

        [Parameter(Mandatory = $true, ParameterSetName = 'NoVcs')]
        [string]$Provider,

        [Parameter(Mandatory = $false, ParameterSetName = 'NoVcs')]
        [string]$Namespace,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vcs')]
        [string]$Branch,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vcs')]
        [string]$InitialVersion,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vcs')]
        [hashtable]$TestConfig,

        [Parameter(Mandatory = $false)]
        [bool]$NoCode
    )

    if ($Name) {
        $attributes = @{ name = $Name; provider = $Provider; 'registry-name' = 'private' }
        if ($PSBoundParameters.ContainsKey('NoCode')) { $attributes['no-code'] = $NoCode }
        if ($Namespace) {
            $attributes.namespace = $Namespace
            $attributes.'registry-name' = 'public'
        }
        $body = @{ data = @{ type = 'registry-modules'; attributes = $attributes } } | ConvertTo-Json -Depth 10

        if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create $($attributes.'registry-name') registry module: $Name/$Provider")) {
            return Invoke-TfcApi -Uri "/organizations/$Organization/registry-modules" -Method POST -Body $body
        }
        return
    }

    $attributes = @{
        'vcs-repo' = @{
            identifier = $VcsRepoIdentifier
            'oauth-token-id' = $OAuthTokenId
            'display-identifier' = $VcsRepoIdentifier
        }
    }
    if ($Branch) { $attributes['vcs-repo']['branch'] = $Branch }
    if ($InitialVersion) { $attributes['initial-version'] = $InitialVersion }
    if ($TestConfig) { $attributes['test-config'] = $TestConfig }
    if ($PSBoundParameters.ContainsKey('NoCode')) { $attributes['no-code'] = $NoCode }
    $body = @{ data = @{ type = 'registry-modules'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating registry module from VCS: $VcsRepoIdentifier"
    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create registry module: $VcsRepoIdentifier")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/registry-modules/vcs" -Method POST -Body $body
    }
}
