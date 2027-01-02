<#
.SYNOPSIS
    Updates a project
.DESCRIPTION
    Updates an existing project in Terraform Cloud, including project-level
    defaults that inherit to workspaces.
.PARAMETER ProjectId
    The project ID
.PARAMETER Name
    New name for the project
.PARAMETER Description
    New description for the project
.PARAMETER DefaultExecutionMode
    Updated default execution mode: 'remote', 'local', or 'agent'
.PARAMETER DefaultAgentPoolId
    Updated default agent pool ID (pass empty string to clear)
.PARAMETER AutoDestroyActivityDuration
    Updated auto-destroy inactivity duration (e.g., "14d")
.PARAMETER TagBindings
    The tags of the project, each a hashtable with key and value. They replace all tags that it has, and an empty list removes
    them all. Set-TfcProjectTagBinding adds tags and keeps the others
.PARAMETER StacksDefaultExecutionMode
    Where runs of the Stacks in the project take place by default: remote, agent, or inherit to use the default of the organization again
.PARAMETER StacksDefaultAgentPoolId
    The ID of the agent pool for the default execution mode agent of the Stacks
.EXAMPLE
    Update-TfcProject -ProjectId "prj-123" -Name "new-name"
.EXAMPLE
    Update-TfcProject -ProjectId "prj-123" -TagBindings @{ key = "env"; value = "test" }, @{ key = "team"; value = "web" }

    Gives the project these two tags and removes its other tags
.EXAMPLE
    Update-TfcProject -ProjectId "prj-123" -DefaultExecutionMode "agent" -DefaultAgentPoolId "apool-abc123"
.EXAMPLE
    Update-TfcProject -ProjectId "prj-abc123" -DefaultExecutionMode "inherit"
.OUTPUTS
    PSCustomObject representing the updated project
#>
function Update-TfcProject {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [ValidateSet('remote', 'local', 'agent', 'inherit')]
        [string]$DefaultExecutionMode,

        [Parameter(Mandatory = $false)]
        [string]$DefaultAgentPoolId,

        [Parameter(Mandatory = $false)]
        [string]$AutoDestroyActivityDuration,

        [Parameter(Mandatory = $false)]
        [AllowEmptyCollection()]
        [hashtable[]]$TagBindings,

        [Parameter(Mandatory = $false)]
        [ValidateSet('remote', 'agent', 'inherit')]
        [string]$StacksDefaultExecutionMode,

        [Parameter(Mandatory = $false)]
        [string]$StacksDefaultAgentPoolId
    )

    $attributes = @{}
    if ($PSBoundParameters.ContainsKey('Name')) { $attributes['name'] = $Name }
    if ($PSBoundParameters.ContainsKey('Description')) { $attributes['description'] = $Description }
    if ($PSBoundParameters.ContainsKey('AutoDestroyActivityDuration')) { $attributes['auto-destroy-activity-duration'] = $AutoDestroyActivityDuration }

    $relationships = @{}
    # Workspaces and Stacks have a default of their own each. With inherit, the project does not overwrite the one of the organization.
    $overwrites = @{}
    foreach ($prefix in '', 'stacks-') {
        $mode, $poolName = if ($prefix) { $StacksDefaultExecutionMode, 'StacksDefaultAgentPoolId' } else { $DefaultExecutionMode, 'DefaultAgentPoolId' }
        if ($mode -eq 'inherit') {
            $overwrites["${prefix}default-execution-mode"] = $false
            $overwrites["${prefix}default-agent-pool"] = $false
        }
        elseif ($mode) { $attributes["${prefix}default-execution-mode"] = $mode }
        if ($PSBoundParameters.ContainsKey($poolName)) {
            $pool = $PSBoundParameters[$poolName]
            $relationships["${prefix}default-agent-pool"] = @{ data = $(if ($pool) { @{ type = 'agent-pools'; id = $pool } }) }
        }
    }
    if ($overwrites.Count -gt 0) { $attributes['setting-overwrites'] = $overwrites }

    $action = 'Update project'
    if ($PSBoundParameters.ContainsKey('TagBindings')) {
        $relationships['tag-bindings'] = @{ data = @(ConvertTo-TagBinding $TagBindings) }
        $action = 'Update project and replace all its tags'
    }

    if ($attributes.Count -eq 0 -and $relationships.Count -eq 0) {
        throw "At least one attribute must be provided for update"
    }

    $data = @{ type = "projects" }
    if ($attributes.Count -gt 0) { $data['attributes'] = $attributes }
    if ($relationships.Count -gt 0) { $data['relationships'] = $relationships }

    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    Write-Verbose "Updating project: $ProjectId"
    if ($PSCmdlet.ShouldProcess("Project: $ProjectId", $action)) {
        return Invoke-TfcApi -Uri "/projects/$ProjectId" -Method PATCH -Body $body
    }
}
