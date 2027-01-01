<#
.SYNOPSIS
    Changes a run task configuration
.DESCRIPTION
    Changes when a run task starts, what happens when it fails, or where it applies. What is not given stays as it is.
.PARAMETER TaskConfigId
    The ID of the run task configuration (format: taskcfg-xxxxx)
.PARAMETER EnforcementLevel
    What happens when the run task fails: advisory shows a warning, mandatory stops the run
.PARAMETER Stages
    The stages in which the run task starts, in place of the existing ones
.PARAMETER Global
    Apply the run task to every workspace of the organization
.PARAMETER ProjectIds
    Apply the run task to the workspaces of the projects with these IDs, in place of the existing ones
.EXAMPLE
    Update-TfcRunTaskConfig -TaskConfigId "taskcfg-123" -EnforcementLevel mandatory
.EXAMPLE
    Update-TfcRunTaskConfig -TaskConfigId "taskcfg-123" -ProjectIds "prj-123", "prj-456"
#>
function Update-TfcRunTaskConfig {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium', DefaultParameterSetName = 'Keep')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TaskConfigId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('advisory', 'mandatory')]
        [string]$EnforcementLevel,

        [Parameter(Mandatory = $false)]
        [ValidateSet('pre_plan', 'post_plan', 'pre_apply', 'post_apply')]
        [string[]]$Stages,

        [Parameter(Mandatory = $true, ParameterSetName = 'Global')]
        [switch]$Global,

        [Parameter(Mandatory = $true, ParameterSetName = 'Projects')]
        [string[]]$ProjectIds
    )

    # An update replaces the whole configuration, so what stays the same has to be sent too.
    $current = (Invoke-TfcApi -Uri "/task-configs/$TaskConfigId").data
    if (-not $EnforcementLevel) { $EnforcementLevel = $current.attributes.'enforcement-level' }
    if (-not $Stages) { $Stages = $current.attributes.'allowed-stages' }
    if ($PSCmdlet.ParameterSetName -eq 'Keep') {
        $Global = $current.attributes.global
        $ProjectIds = $current.relationships.projects.data.id
    }

    $data = @{
        type       = 'task-configs'
        id         = $TaskConfigId
        attributes = @{
            global              = [bool]$Global
            'enforcement-level' = $EnforcementLevel
            'allowed-stages'    = @($Stages)
        }
    }
    if ($ProjectIds) {
        $data['relationships'] = @{ projects = @{ data = @($ProjectIds | ForEach-Object { @{ type = 'projects'; id = $_ } }) } }
    }

    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Run Task Configuration: $TaskConfigId", "Update")) {
        return Invoke-TfcApi -Uri "/task-configs/$TaskConfigId" -Method PATCH -Body $body
    }
}
