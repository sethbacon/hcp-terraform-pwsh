<#
.SYNOPSIS
    Attaches a run task to an organization or to projects
.DESCRIPTION
    Creates a run task configuration. The run task then applies to every workspace of the organization, or to every workspace
    in the given projects. Add-TfcWorkspaceRunTask attaches a run task to one workspace.
.PARAMETER Organization
    The name of the organization
.PARAMETER RunTaskId
    The ID of the run task (format: task-xxxxx)
.PARAMETER EnforcementLevel
    What happens when the run task fails: advisory shows a warning, mandatory stops the run
.PARAMETER Stages
    The stages in which the run task starts
.PARAMETER Global
    Apply the run task to every workspace of the organization
.PARAMETER ProjectIds
    Apply the run task to the workspaces of the projects with these IDs
.EXAMPLE
    New-TfcRunTaskConfig -Organization "my-org" -RunTaskId "task-123" -EnforcementLevel advisory -Global
.EXAMPLE
    New-TfcRunTaskConfig -Organization "my-org" -RunTaskId "task-123" -EnforcementLevel mandatory -Stages pre_plan, post_plan -ProjectIds "prj-123"
#>
function New-TfcRunTaskConfig {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium', DefaultParameterSetName = 'Projects')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$RunTaskId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('advisory', 'mandatory')]
        [string]$EnforcementLevel,

        [Parameter(Mandatory = $false)]
        [ValidateSet('pre_plan', 'post_plan', 'pre_apply', 'post_apply')]
        [string[]]$Stages = 'post_plan',

        [Parameter(Mandatory = $true, ParameterSetName = 'Global')]
        [switch]$Global,

        [Parameter(Mandatory = $true, ParameterSetName = 'Projects')]
        [string[]]$ProjectIds
    )

    # The owner is found only by the exact name of the organization, while addresses ignore upper and lower case.
    $owner = (Invoke-TfcApi -Uri "/organizations/$Organization").data.id

    $relationships = @{
        task  = @{ data = @{ type = 'tasks'; id = $RunTaskId } }
        owner = @{ data = @{ type = 'organizations'; id = $owner } }
    }
    if ($ProjectIds) {
        $relationships['projects'] = @{ data = @($ProjectIds | ForEach-Object { @{ type = 'projects'; id = $_ } }) }
    }

    $body = @{
        data = @{
            type          = 'task-configs'
            attributes    = @{
                global              = [bool]$Global
                'enforcement-level' = $EnforcementLevel
                'allowed-stages'    = @($Stages)
            }
            relationships = $relationships
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Attach run task $RunTaskId")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/task-configs" -Method POST -Body $body
    }
}
