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
        [string]$Namespace
    )

    if ($Name) {
        $attributes = @{ name = $Name; provider = $Provider; 'registry-name' = 'private' }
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

    $body = @{
        data = @{
            type = "registry-modules"
            attributes = @{
                "vcs-repo" = @{
                    identifier = $VcsRepoIdentifier
                    "oauth-token-id" = $OAuthTokenId
                    "display-identifier" = $VcsRepoIdentifier
                }
            }
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating registry module from VCS: $VcsRepoIdentifier"
    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create registry module: $VcsRepoIdentifier")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/registry-modules/vcs" -Method POST -Body $body
    }
}
