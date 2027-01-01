<#
.SYNOPSIS
    Creates a registry provider
.DESCRIPTION
    Creates a private provider in the registry of an organization. With Namespace, a provider of the public registry appears there
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The provider name
.PARAMETER RegistryName
    The registry name (default: "private", or "public" with Namespace)
.PARAMETER Namespace
    The namespace of a public provider, for example hashicorp
.EXAMPLE
    New-TfcRegistryProvider -Organization "my-org" -Name "custom-provider"
.EXAMPLE
    New-TfcRegistryProvider -Organization "my-org" -Name "aws" -Namespace "hashicorp"
.OUTPUTS
    PSCustomObject representing the created registry provider
#>
function New-TfcRegistryProvider {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$RegistryName = $(if ($Namespace) { "public" } else { "private" }),

        [Parameter(Mandatory = $false)]
        [string]$Namespace
    )

    $body = @{
        data = @{
            type = "registry-providers"
            attributes = @{
                name = $Name
                namespace = if ($Namespace) { $Namespace } else { $Organization }
                "registry-name" = $RegistryName
            }
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating registry provider '$Name' in organization: $Organization"
    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create registry provider: $Name")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/registry-providers" -Method POST -Body $body
    }
}
