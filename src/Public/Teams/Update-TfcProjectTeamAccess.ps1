<#
.SYNOPSIS
    Updates team access for a project
.DESCRIPTION
    Updates the access level and custom permissions for a team's access to a project
.PARAMETER TeamProjectId
    The team project relationship ID
.PARAMETER Access
    Access level ('read', 'write', 'maintain', 'admin', or 'custom')
.PARAMETER RunsAccess
    Custom permission for runs ('read', 'plan', or 'apply'); this and the following ones need the access level 'custom'
.PARAMETER VariablesAccess
    Custom permission for variables ('none', 'read', or 'write')
.PARAMETER StateVersionsAccess
    Custom permission for state versions ('none', 'read-outputs', 'read', or 'write')
.PARAMETER SentinelMocksAccess
    Custom permission for sentinel mocks ('none' or 'read')
.PARAMETER WorkspaceLockingAccess
    Whether the team may lock and unlock workspaces
.PARAMETER SettingsAccess
    Custom permission for the settings of the project ('read', 'update', or 'delete')
.PARAMETER TeamsAccess
    Custom permission for the teams of the project ('none', 'read', or 'manage')
.PARAMETER WorkspaceCreateAccess
    Whether the team may create workspaces in the project
.PARAMETER WorkspaceDeleteAccess
    Whether the team may delete workspaces of the project
.PARAMETER WorkspaceMoveAccess
    Whether the team may move workspaces into and out of the project
.PARAMETER RunTasksAccess
    Whether the team may manage the run tasks of the workspaces
.EXAMPLE
    Update-TfcProjectTeamAccess -TeamProjectId "tprj-abc123" -Access "write"
#>
function Update-TfcProjectTeamAccess {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamProjectId,
        [Parameter(Mandatory = $false)]
        [ValidateSet('read', 'write', 'maintain', 'admin', 'custom')]
        [string]$Access,
        [Parameter(Mandatory = $false)]
        [ValidateSet('read', 'plan', 'apply')]
        [string]$RunsAccess,
        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'read', 'write')]
        [string]$VariablesAccess,
        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'read-outputs', 'read', 'write')]
        [string]$StateVersionsAccess,
        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'read')]
        [string]$SentinelMocksAccess,
        [Parameter(Mandatory = $false)]
        [bool]$WorkspaceLockingAccess,

        [Parameter(Mandatory = $false)]
        [ValidateSet('read', 'update', 'delete')]
        [string]$SettingsAccess,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'read', 'manage')]
        [string]$TeamsAccess,

        [Parameter(Mandatory = $false)]
        [bool]$WorkspaceCreateAccess,

        [Parameter(Mandatory = $false)]
        [bool]$WorkspaceDeleteAccess,

        [Parameter(Mandatory = $false)]
        [bool]$WorkspaceMoveAccess,

        [Parameter(Mandatory = $false)]
        [bool]$RunTasksAccess
    )

    Initialize-TfcConnection

    $body = @{
        data = @{
            type = "team-projects"
            attributes = ConvertTo-ProjectTeamAccess -Parameters $PSBoundParameters
        }
    }



    $requestBody = $body | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Team Project Access '$TeamProjectId'", "Update access")) {
        Write-Verbose "Updating team project access: $TeamProjectId"
        return Invoke-TfcApi -Uri "/team-projects/$TeamProjectId" -Method PATCH -Body $requestBody
    }
}
