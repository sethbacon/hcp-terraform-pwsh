<#
.SYNOPSIS
    Attaches a run task to a workspace
.DESCRIPTION
    Creates a relationship between a run task and a workspace
.PARAMETER WorkspaceId
    The workspace ID
.PARAMETER RunTaskId
    The run task ID to attach
.PARAMETER EnforcementLevel
    Enforcement level: 'advisory' or 'mandatory'
.PARAMETER Stage
    Stage to run: 'pre_plan', 'post_plan', 'pre_apply', or 'post_apply'
.PARAMETER Stages
    When to run the task, in place of -Stage, if it runs more than once
.EXAMPLE
    Add-TfcWorkspaceRunTask -WorkspaceId "ws-123" -RunTaskId "task-abc" -EnforcementLevel "mandatory" -Stage "pre_plan"
.OUTPUTS
    PSCustomObject representing the workspace task relationship
#>
function Add-TfcWorkspaceRunTask {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [string]$RunTaskId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('advisory', 'mandatory')]
        [string]$EnforcementLevel,

        [Parameter(Mandatory = $false)]
        [ValidateSet('pre_plan', 'post_plan', 'pre_apply', 'post_apply')]
        [string]$Stage = 'post_plan',

        [Parameter(Mandatory = $false)]
        [ValidateSet('pre_plan', 'post_plan', 'pre_apply', 'post_apply')]
        [string[]]$Stages
    )

    if (-not (Test-WorkspaceIdFormat -WorkspaceId $WorkspaceId)) {
        throw "Invalid workspace ID format. Expected format: ws-xxxxxxxxxx"
    }

    $attributes = @{ 'enforcement-level' = $EnforcementLevel }
    if ($Stages) { $attributes['stages'] = $Stages } else { $attributes['stage'] = $Stage }

    $body = @{
        data = @{
            type = "workspace-tasks"
            attributes = $attributes
            relationships = @{
                task = @{
                    data = @{
                        type = "tasks"
                        id = $RunTaskId
                    }
                }
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Attach run task: $RunTaskId")) {
        Write-Verbose "Attaching run task $RunTaskId to workspace $WorkspaceId"
        return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/tasks" -Method POST -Body $body
    }
}
