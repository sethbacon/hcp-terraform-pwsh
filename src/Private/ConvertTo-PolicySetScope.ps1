<#
.SYNOPSIS
    Converts the parameters that say where a policy set applies to attributes and relationships of the API
#>
function ConvertTo-PolicySetScope {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters
    )

    $attributes = @{}
    if ($Parameters.ContainsKey('ScopingType')) { $attributes['scoping-type'] = $Parameters['ScopingType'] }
    if ($Parameters.ContainsKey('PolicyUpdatePatterns')) { $attributes['policy-update-patterns'] = @($Parameters['PolicyUpdatePatterns']) }
    if ($Parameters.ContainsKey('TagSelectors')) {
        $attributes['tag-selectors'] = @($Parameters['TagSelectors'] | ForEach-Object { @{ 'tag-key' = $_['key']; 'tag-value' = $_['value']; 'is-exclude' = [bool]$_['exclude'] } })
    }

    return @{
        attributes    = $attributes
        relationships = ConvertTo-IdRelationship -Parameters $Parameters -Names @{
            ExcludedProjectIds   = 'project-exclusions', 'projects'
            ExcludedStackIds     = 'stack-exclusions', 'stacks'
            ExcludedWorkspaceIds = 'workspace-exclusions', 'workspaces'
            ProjectIds           = 'projects', 'projects'
            StackIds             = 'stacks', 'stacks'
            WorkspaceIds         = 'workspaces', 'workspaces'
        }
    }
}
