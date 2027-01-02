<#
.SYNOPSIS
    Updates an agent pool
.DESCRIPTION
    Updates an existing agent pool. Supports updating allowed-projects and
    excluded-workspaces relationships.
.PARAMETER AgentPoolId
    The agent pool ID
.PARAMETER Name
    New name for the pool
.PARAMETER OrganizationScoped
    Whether the pool is available to all workspaces
.PARAMETER AllowedProjects
    Array of project IDs allowed to use this pool (replaces the existing list)
.PARAMETER ExcludedWorkspaces
    Array of workspace IDs that should NOT use this pool (replaces the existing list)
.PARAMETER AllowedWorkspaces
    The IDs of the workspaces that can use this pool (only when -OrganizationScoped:$false)
.PARAMETER AllowedStacks
    The IDs of the Stacks that can use this pool (only when -OrganizationScoped:$false)
.PARAMETER AllowedModules
    The IDs of the registry modules whose tests can use this pool (only when -OrganizationScoped:$false)
.PARAMETER ExcludedStacks
    The IDs of the Stacks that cannot use this pool
.PARAMETER ExcludedModules
    The IDs of the registry modules whose tests cannot use this pool
.EXAMPLE
    Update-TfcAgentPool -AgentPoolId "apool-abc123" -Name "new-name"
.EXAMPLE
    Update-TfcAgentPool -AgentPoolId "apool-abc123" -AllowedProjects @("prj-xyz789")
.OUTPUTS
    PSCustomObject representing the updated agent pool
#>
function Update-TfcAgentPool {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$AgentPoolId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [bool]$OrganizationScoped,

        [Parameter(Mandatory = $false)]
        [string[]]$AllowedProjects,

        [Parameter(Mandatory = $false)]
        [string[]]$ExcludedWorkspaces,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$AllowedWorkspaces,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$AllowedStacks,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$AllowedModules,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$ExcludedStacks,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$ExcludedModules
    )

    $attributes = @{}
    if ($PSBoundParameters.ContainsKey('Name')) { $attributes['name'] = $Name }
    if ($PSBoundParameters.ContainsKey('OrganizationScoped')) { $attributes['organization-scoped'] = $OrganizationScoped }

    $relationships = ConvertTo-AgentPoolScope -Parameters $PSBoundParameters

    if ($attributes.Count -eq 0 -and $relationships.Count -eq 0) {
        throw "At least one attribute or relationship must be specified for update"
    }

    $data = @{ type = "agent-pools" }
    if ($attributes.Count -gt 0) { $data['attributes'] = $attributes }
    if ($relationships.Count -gt 0) { $data['relationships'] = $relationships }

    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    Write-Verbose "Updating agent pool: $AgentPoolId"
    if ($PSCmdlet.ShouldProcess("Agent Pool: $AgentPoolId", "Update agent pool")) {
        return Invoke-TfcApi -Uri "/agent-pools/$AgentPoolId" -Method PATCH -Body $body
    }
}
