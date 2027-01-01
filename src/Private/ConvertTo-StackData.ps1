<#
.SYNOPSIS
    Converts the parameters of New-TfcStack and Update-TfcStack to the data of the request
.DESCRIPTION
    Takes the bound parameters of the function, so that only what was given is sent.
#>
function ConvertTo-StackData {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters
    )

    $names = @{
        DebuggingMode      = 'debugging-mode'
        Description        = 'description'
        ExecutionMode      = 'execution-mode'
        Name               = 'name'
        SpeculativeEnabled = 'speculative-enabled'
        TriggerPatterns    = 'trigger-patterns'
        VcsRepo            = 'vcs-repo'
        WorkingDirectory   = 'working-directory'
    }

    $attributes = @{}
    foreach ($name in $names.Keys) {
        if ($Parameters.ContainsKey($name)) { $attributes[$names[$name]] = $Parameters[$name] }
    }

    # The mode and the agent pool come from the project when the Stack does not overwrite them.
    if ($attributes['execution-mode'] -eq 'inherit') {
        $attributes.Remove('execution-mode')
        $attributes['setting-overwrites'] = @{ 'execution-mode' = $false; 'agent-pool' = $false }
    }

    $relationships = @{}
    if ($Parameters['ProjectId']) { $relationships['project'] = @{ data = @{ type = 'projects'; id = $Parameters['ProjectId'] } } }
    if ($Parameters['AgentPoolId']) { $relationships['agent-pool'] = @{ data = @{ type = 'agent-pools'; id = $Parameters['AgentPoolId'] } } }

    $data = @{ type = 'stacks'; attributes = $attributes }
    if ($relationships.Count -gt 0) { $data['relationships'] = $relationships }
    return $data
}
