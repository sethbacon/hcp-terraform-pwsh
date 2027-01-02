<#
.SYNOPSIS
    Converts the permissions of a team in a project to attributes of the API
.DESCRIPTION
    The API only accepts the single permissions with the access "custom".
#>
function ConvertTo-ProjectTeamAccess {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters
    )

    $groups = @{
        'project-access'   = @{
            SettingsAccess = 'settings'
            TeamsAccess    = 'teams'
        }
        'workspace-access' = @{
            RunsAccess             = 'runs'
            RunTasksAccess         = 'run-tasks'
            SentinelMocksAccess    = 'sentinel-mocks'
            StateVersionsAccess    = 'state-versions'
            VariablesAccess        = 'variables'
            WorkspaceCreateAccess  = 'create'
            WorkspaceDeleteAccess  = 'delete'
            WorkspaceLockingAccess = 'locking'
            WorkspaceMoveAccess    = 'move'
        }
    }

    $attributes = @{}
    if ($Parameters.ContainsKey('Access')) { $attributes['access'] = $Parameters['Access'] }
    foreach ($group in $groups.Keys) {
        $permissions = @{}
        foreach ($name in $groups[$group].Keys) {
            if ($Parameters.ContainsKey($name)) { $permissions[$groups[$group][$name]] = $Parameters[$name] }
        }
        if ($permissions.Count -gt 0) { $attributes[$group] = $permissions }
    }
    return $attributes
}
