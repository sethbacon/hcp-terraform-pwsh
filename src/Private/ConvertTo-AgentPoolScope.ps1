<#
.SYNOPSIS
    Converts the parameters that say who can use an agent pool to relationships of the API
#>
function ConvertTo-AgentPoolScope {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters
    )

    return ConvertTo-IdRelationship -Parameters $Parameters -Names @{
        AllowedModules     = 'allowed-modules', 'registry-modules'
        AllowedProjects    = 'allowed-projects', 'projects'
        AllowedStacks      = 'allowed-stacks', 'stacks'
        AllowedWorkspaces  = 'allowed-workspaces', 'workspaces'
        ExcludedModules    = 'excluded-modules', 'registry-modules'
        ExcludedStacks     = 'excluded-stacks', 'stacks'
        ExcludedWorkspaces = 'excluded-workspaces', 'workspaces'
    }
}
