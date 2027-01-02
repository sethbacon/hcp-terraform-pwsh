<#
.SYNOPSIS
    Converts optional parameters of New-TfcWorkspace and Update-TfcWorkspace to attributes of the API
.DESCRIPTION
    Takes the bound parameters of the function, so that only what was given is sent.
#>
function ConvertTo-WorkspaceAttribute {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters
    )

    $names = @{
        AgentPoolId                 = 'agent-pool-id'
        AllowDestroyPlan            = 'allow-destroy-plan'
        AssessmentsEnabled          = 'assessments-enabled'
        AutoApplyRunTrigger         = 'auto-apply-run-trigger'
        AutoDestroyActivityDuration = 'auto-destroy-activity-duration'
        AutoDestroyAt               = 'auto-destroy-at'
        ExecutionMode               = 'execution-mode'
        FileTriggersEnabled         = 'file-triggers-enabled'
        GlobalRemoteState           = 'global-remote-state'
        HyokEnabled                 = 'hyok-enabled'
        ProjectRemoteState          = 'project-remote-state'
        QueueAllRuns                = 'queue-all-runs'
        SourceName                  = 'source-name'
        SourceUrl                   = 'source-url'
        SpeculativeEnabled          = 'speculative-enabled'
        TriggerPatterns             = 'trigger-patterns'
        TriggerPrefixes             = 'trigger-prefixes'
    }

    $attributes = @{}
    foreach ($name in $names.Keys) {
        if ($Parameters.ContainsKey($name)) { $attributes[$names[$name]] = $Parameters[$name] }
    }

    if ($Parameters['AutoDestroyAt']) {
        $attributes['auto-destroy-at'] = $Parameters['AutoDestroyAt'].ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ', [cultureinfo]::InvariantCulture)
    }

    # The API removes a setting with null.
    if ($attributes['auto-destroy-activity-duration'] -eq '') { $attributes['auto-destroy-activity-duration'] = $null }

    # The mode and the agent pool come from the project again when the workspace does not overwrite them.
    if ($attributes['execution-mode'] -eq 'inherit') {
        $attributes.Remove('execution-mode')
        $attributes['setting-overwrites'] = @{ 'execution-mode' = $false; 'agent-pool' = $false }
    }

    return $attributes
}
