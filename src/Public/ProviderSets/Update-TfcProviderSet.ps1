<#
.SYNOPSIS
    Updates a provider set
.DESCRIPTION
    Changes only what is given. -ProjectIds and -WorkspaceIds replace the whole list.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProviderSetId
    The ID of the provider set (format: provset-xxxxx)
.PARAMETER Name
    The new name of the provider set
.PARAMETER ProviderSource
    The full address of the provider, such as registry.terraform.io/hashicorp/aws
.PARAMETER Configuration
    The provider block in HCL
.PARAMETER Description
    A description of the provider set
.PARAMETER Global
    Whether every no-code workspace of the organization uses the provider set
.PARAMETER Priority
    Whether this configuration is used in place of one that is set for a project or workspace
.PARAMETER ProjectIds
    The IDs of all projects that use the provider set. An empty list removes all
.PARAMETER WorkspaceIds
    The IDs of all workspaces that use the provider set. An empty list removes all
.EXAMPLE
    Update-TfcProviderSet -ProviderSetId "provset-123" -Priority $true
.EXAMPLE
    Update-TfcProviderSet -ProviderSetId "provset-123" -ProjectIds "prj-123", "prj-456"
#>
function Update-TfcProviderSet {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProviderSetId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$ProviderSource,

        [Parameter(Mandatory = $false)]
        [string]$Configuration,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [bool]$Global,

        [Parameter(Mandatory = $false)]
        [bool]$Priority,

        [Parameter(Mandatory = $false)]
        [AllowEmptyCollection()]
        [string[]]$ProjectIds,

        [Parameter(Mandatory = $false)]
        [AllowEmptyCollection()]
        [string[]]$WorkspaceIds
    )

    $attributes = @{}
    if ($PSBoundParameters.ContainsKey('Name')) { $attributes['name'] = $Name }
    if ($PSBoundParameters.ContainsKey('Description')) { $attributes['description'] = $Description }
    if ($PSBoundParameters.ContainsKey('ProviderSource')) { $attributes['provider-source'] = $ProviderSource }
    if ($PSBoundParameters.ContainsKey('Configuration')) { $attributes['configuration-hcl'] = $Configuration }
    if ($PSBoundParameters.ContainsKey('Global')) { $attributes['global'] = $Global }
    if ($PSBoundParameters.ContainsKey('Priority')) { $attributes['priority'] = $Priority }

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

    if ($PSCmdlet.ShouldProcess("Provider set: $ProviderSetId", "Update")) {
        return Invoke-TfcApi -Uri "/provider-sets/$ProviderSetId" -Method PATCH -Body $body
    }
}
