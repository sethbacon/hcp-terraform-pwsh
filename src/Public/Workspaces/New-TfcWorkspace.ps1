<#
.SYNOPSIS
    Creates a new workspace
.DESCRIPTION
    Creates a new workspace in a Terraform Cloud organization
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The workspace name
.PARAMETER TerraformVersion
    The Terraform version to use (default: "latest")
.PARAMETER WorkingDirectory
    The working directory for Terraform operations
.PARAMETER Description
    Optional description for the workspace
.PARAMETER AutoApply
    Whether to automatically apply successful plans
.PARAMETER VcsRepo
    VCS repository configuration (hashtable with repo-identifier, branch, etc.)
.PARAMETER ProjectId
    The ID of the project for the workspace. Without it, the workspace is created in the default project of the
    organization
.PARAMETER ExecutionMode
    Where Terraform runs: 'remote', 'local' or 'agent'. Without it, the workspace uses the mode of its project
.PARAMETER AgentPoolId
    The ID of the agent pool, for the execution mode 'agent'
.PARAMETER AutoApplyRunTrigger
    Whether to automatically apply the runs that a run trigger starts
.PARAMETER QueueAllRuns
    Whether a change in the repository starts a run before the first run was started by hand
.PARAMETER SpeculativeEnabled
    Whether pull requests start a plan (default: $true)
.PARAMETER FileTriggersEnabled
    Whether only changes of certain files start a run. With $false every push starts one (default: $true)
.PARAMETER TriggerPatterns
    The files whose changes start a run, as glob patterns such as "modules/**/*.tf"
.PARAMETER GlobalRemoteState
    Whether all workspaces of the organization can read the state of this one
.PARAMETER AllowDestroyPlan
    Whether destroy plans are allowed (default: $true)
.PARAMETER AssessmentsEnabled
    Whether health assessments, such as drift detection, run. HCP Terraform ignores this without an error when the plan of the
    organization does not have them
.PARAMETER AutoDestroyAt
    When to destroy the resources of the workspace. HCP Terraform ignores this without an error when the
    plan of the organization does not have it
.PARAMETER AutoDestroyActivityDuration
    Destroy the resources after this time without activity, in days or hours, such as "14d" or "24h". HCP Terraform
    ignores this without an error when the plan of the organization does not have it
.PARAMETER TagBindings
    The tags of the workspace, each a hashtable with key and value
.PARAMETER SourceName
    The name of the program that creates the workspace, which HCP Terraform shows with it
.PARAMETER SourceUrl
    The address of the program that creates the workspace
.PARAMETER HyokEnabled
    Whether to encrypt the artifacts of the workspace with your own key. HCP Terraform ignores this without an error when the
    organization does not have it
.PARAMETER TriggerPrefixes
    Folders of the repository, next to the working directory, whose changes start a run. Use -TriggerPatterns or this
.PARAMETER ProjectRemoteState
    Whether all workspaces of the project can read the state (Terraform Enterprise only). Do not use it together with -GlobalRemoteState
.EXAMPLE
    New-TfcWorkspace -Organization "my-org" -Name "new-workspace"
.EXAMPLE
    New-TfcWorkspace -Organization "my-org" -Name "new-workspace" -AutoApply -TerraformVersion "1.5.0"
.EXAMPLE
    New-TfcWorkspace -Organization "my-org" -Name "new-workspace" -ProjectId "prj-123" -ExecutionMode agent -AgentPoolId "apool-123"

    Creates the workspace in a project and runs Terraform on your own agents
.EXAMPLE
    New-TfcWorkspace -Organization "my-org" -Name "new-workspace" -TagBindings @{ key = "env"; value = "test" }
.OUTPUTS
    PSCustomObject representing the created workspace
#>
function New-TfcWorkspace {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$TerraformVersion = "latest",

        [Parameter(Mandatory = $false)]
        [string]$WorkingDirectory,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [switch]$AutoApply,

        [Parameter(Mandatory = $false)]
        [hashtable]$VcsRepo,

        [Parameter(Mandatory = $false)]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('remote', 'local', 'agent')]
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
        [datetime]$AutoDestroyAt,

        [Parameter(Mandatory = $false)]
        [ValidatePattern('^([1-9]\d{0,3}[dh])?$')]
        [string]$AutoDestroyActivityDuration,

        [Parameter(Mandatory = $false)]
        [hashtable[]]$TagBindings,

        [Parameter(Mandatory = $false)]
        [string]$SourceName,

        [Parameter(Mandatory = $false)]
        [string]$SourceUrl,

        [Parameter(Mandatory = $false)]
        [bool]$HyokEnabled,

        [Parameter(Mandatory = $false)]
        [string[]]$TriggerPrefixes,

        [Parameter(Mandatory = $false)]
        [bool]$ProjectRemoteState
    )

    $attributes = ConvertTo-WorkspaceAttribute -Parameters $PSBoundParameters
    $attributes['name'] = $Name
    $attributes['terraform-version'] = $TerraformVersion
    $attributes['auto-apply'] = $AutoApply.IsPresent

    if ($WorkingDirectory) {
        $attributes['working-directory'] = $WorkingDirectory
    }

    if ($Description) {
        $attributes['description'] = $Description
    }

    if ($VcsRepo) {
        $attributes['vcs-repo'] = $VcsRepo
    }

    $data = @{
        type = "workspaces"
        attributes = $attributes
    }

    if ($ProjectId -or $TagBindings) {
        $data['relationships'] = @{}
        if ($ProjectId) { $data.relationships['project'] = @{ data = @{ type = 'projects'; id = $ProjectId } } }
        if ($TagBindings) { $data.relationships['tag-bindings'] = @{ data = @(ConvertTo-TagBinding $TagBindings) } }
    }

    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating workspace '$Name' in organization '$Organization'"
    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create workspace: $Name")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/workspaces" -Method POST -Body $body
    }
}
