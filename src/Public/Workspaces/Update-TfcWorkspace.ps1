<#
.SYNOPSIS
    Updates a workspace
.DESCRIPTION
    Updates an existing workspace in Terraform Cloud
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The workspace name
.PARAMETER NewName
    New name for the workspace (optional)
.PARAMETER TerraformVersion
    The Terraform version to use
.PARAMETER WorkingDirectory
    The working directory for Terraform operations
.PARAMETER Description
    Description for the workspace
.PARAMETER AutoApply
    Whether to automatically apply successful plans
.PARAMETER VcsRepo
    VCS repository configuration (hashtable with identifier, branch, etc.). What it leaves out stays as it is. Use
    Remove-TfcWorkspaceVCS to disconnect the repository
.PARAMETER ProjectId
    The ID of the project to move the workspace to
.PARAMETER ExecutionMode
    Where Terraform runs: 'remote', 'local' or 'agent'. With 'inherit' the workspace uses the mode and the agent pool of its
    project again
.PARAMETER AgentPoolId
    The ID of the agent pool, for the execution mode 'agent'
.PARAMETER AutoApplyRunTrigger
    Whether to automatically apply the runs that a run trigger starts
.PARAMETER QueueAllRuns
    Whether a change in the repository starts a run before the first run was started by hand
.PARAMETER SpeculativeEnabled
    Whether pull requests start a plan
.PARAMETER FileTriggersEnabled
    Whether only changes of certain files start a run. With $false every push starts one
.PARAMETER TriggerPatterns
    The files whose changes start a run, as glob patterns such as "modules/**/*.tf". An empty list removes all patterns
.PARAMETER GlobalRemoteState
    Whether all workspaces of the organization can read the state of this one
.PARAMETER AllowDestroyPlan
    Whether destroy plans are allowed
.PARAMETER AssessmentsEnabled
    Whether health assessments, such as drift detection, run. HCP Terraform ignores this without an error when the plan of the
    organization does not have them
.PARAMETER AutoDestroyAt
    When to destroy the resources of the workspace. With $null the workspace uses the setting of its project again.
    HCP Terraform ignores this without an error when the plan of the organization does not have it
.PARAMETER AutoDestroyActivityDuration
    Destroy the resources after this time without activity, in days or hours, such as "14d" or "24h". With an empty text
    the workspace uses the setting of its project again. HCP Terraform ignores this without an error when the plan of the
    organization does not have it
.PARAMETER TriggerPrefixes
    Folders of the repository, next to the working directory, whose changes start a run. Use -TriggerPatterns or this
.PARAMETER ProjectRemoteState
    Whether all workspaces of the project can read the state (Terraform Enterprise only). Do not use it together with -GlobalRemoteState
.EXAMPLE
    Update-TfcWorkspace -Organization "my-org" -Name "my-workspace" -TerraformVersion "1.5.0"
.EXAMPLE
    Update-TfcWorkspace -Organization "my-org" -Name "my-workspace" -ProjectId "prj-123" -ExecutionMode inherit

    Moves the workspace to another project and uses the execution mode of that project
.EXAMPLE
    Update-TfcWorkspace -Organization "my-org" -Name "my-workspace" -VcsRepo @{ branch = "main" } -TriggerPatterns "modules/**/*.tf"
.OUTPUTS
    PSCustomObject representing the updated workspace
#>
function Update-TfcWorkspace {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$NewName,

        [Parameter(Mandatory = $false)]
        [string]$TerraformVersion,

        [Parameter(Mandatory = $false)]
        [string]$WorkingDirectory,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [bool]$AutoApply,

        [Parameter(Mandatory = $false)]
        [hashtable]$VcsRepo,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('remote', 'local', 'agent', 'inherit')]
        [string]$ExecutionMode,

        [Parameter(Mandatory = $false)]
        [string]$AgentPoolId,

        [Parameter(Mandatory = $false)]
        [bool]$AutoApplyRunTrigger,

        [Parameter(Mandatory = $false)]
        [bool]$QueueAllRuns,

        [Parameter(Mandatory = $false)]
        [bool]$SpeculativeEnabled,

        [Parameter(Mandatory = $false)]
        [bool]$FileTriggersEnabled,

        [Parameter(Mandatory = $false)]
        [string[]]$TriggerPatterns,

        [Parameter(Mandatory = $false)]
        [bool]$GlobalRemoteState,

        [Parameter(Mandatory = $false)]
        [bool]$AllowDestroyPlan,

        [Parameter(Mandatory = $false)]
        [bool]$AssessmentsEnabled,

        [Parameter(Mandatory = $false)]
        [Nullable[datetime]]$AutoDestroyAt,

        [Parameter(Mandatory = $false)]
        [ValidatePattern('^([1-9]\d{0,3}[dh])?$')]
        [string]$AutoDestroyActivityDuration,

        [Parameter(Mandatory = $false)]
        [string[]]$TriggerPrefixes,

        [Parameter(Mandatory = $false)]
        [bool]$ProjectRemoteState
    )

    $attributes = ConvertTo-WorkspaceAttribute -Parameters $PSBoundParameters

    if ($PSBoundParameters.ContainsKey('NewName')) { $attributes['name'] = $NewName }
    if ($PSBoundParameters.ContainsKey('TerraformVersion')) { $attributes['terraform-version'] = $TerraformVersion }
    if ($PSBoundParameters.ContainsKey('WorkingDirectory')) { $attributes['working-directory'] = $WorkingDirectory }
    if ($PSBoundParameters.ContainsKey('Description')) { $attributes['description'] = $Description }
    if ($PSBoundParameters.ContainsKey('AutoApply')) { $attributes['auto-apply'] = $AutoApply }

    if ($VcsRepo) { $attributes['vcs-repo'] = $VcsRepo }

    $data = @{
        type = "workspaces"
        attributes = $attributes
    }

    if ($ProjectId) {
        $data['relationships'] = @{ project = @{ data = @{ type = 'projects'; id = $ProjectId } } }
    }

    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    Write-Verbose "Updating workspace '$Name' in organization '$Organization'"
    if ($PSCmdlet.ShouldProcess("Workspace: $Name", "Update workspace")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/workspaces/$Name" -Method PATCH -Body $body
    }
}
