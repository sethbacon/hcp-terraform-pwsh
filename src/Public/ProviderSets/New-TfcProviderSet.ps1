<#
.SYNOPSIS
    Creates a provider set
.DESCRIPTION
    Creates a provider configuration that HCP Terraform adds to the no-code workspaces of the chosen projects, or of the whole organization.
    A module without a provider block can then be a no-code module.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The name of the provider set
.PARAMETER ProviderSource
    The full address of the provider, such as registry.terraform.io/hashicorp/aws
.PARAMETER Configuration
    The provider block in HCL
.PARAMETER Description
    A description of the provider set
.PARAMETER Global
    Use the provider set for every no-code workspace of the organization
.PARAMETER Priority
    Use this configuration in place of one that is set for a project or workspace
.PARAMETER ProjectIds
    The IDs of the projects that use the provider set. Not together with -Global
.PARAMETER WorkspaceIds
    The IDs of the workspaces that use the provider set. Not together with -Global
.EXAMPLE
    $configuration = @'
    provider "aws" {
      region = "us-east-2"
    }
    '@
    New-TfcProviderSet -Organization "my-org" -Name "aws-east" -ProviderSource "registry.terraform.io/hashicorp/aws" -Configuration $configuration -ProjectIds "prj-123"
#>
function New-TfcProviderSet {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$ProviderSource,

        [Parameter(Mandatory = $true)]
        [string]$Configuration,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [switch]$Global,

        [Parameter(Mandatory = $false)]
        [switch]$Priority,

        [Parameter(Mandatory = $false)]
        [string[]]$ProjectIds,

        [Parameter(Mandatory = $false)]
        [string[]]$WorkspaceIds
    )

    $attributes = @{
        name                = $Name
        'provider-source'   = $ProviderSource
        'configuration-hcl' = $Configuration
        global              = $Global.IsPresent
        priority            = $Priority.IsPresent
    }
    if ($Description) { $attributes['description'] = $Description }

    $relationships = @{}
    if ($PSBoundParameters.ContainsKey('ProjectIds')) {
        $relationships['projects'] = @{ data = @($ProjectIds | ForEach-Object { @{ type = 'projects'; id = $_ } }) }
    }
    if ($PSBoundParameters.ContainsKey('WorkspaceIds')) {
        $relationships['workspaces'] = @{ data = @($WorkspaceIds | ForEach-Object { @{ type = 'workspaces'; id = $_ } }) }
    }

    $data = @{ type = 'provider-sets'; attributes = $attributes }
    if ($relationships.Count) { $data['relationships'] = $relationships }
    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create provider set: $Name")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/provider-sets" -Method POST -Body $body
    }
}
