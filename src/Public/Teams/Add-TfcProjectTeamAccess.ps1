<#
.SYNOPSIS
    Adds team access to a project
.DESCRIPTION
    Grants a team access to a project with configurable permission levels including runs, variables, state versions, sentinel mocks, and workspace locking
.PARAMETER ProjectId
    The project ID
.PARAMETER TeamId
    The team ID to grant access to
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
    Add-TfcProjectTeamAccess -ProjectId "prj-abc123" -TeamId "team-xyz789" -Access "read"
#>
function Add-TfcProjectTeamAccess {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectId,
        [Parameter(Mandatory = $true)]
        [string]$TeamId,
        [Parameter(Mandatory = $true)]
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
            relationships = @{
                team = @{
                    data = @{
                        type = "teams"
                        id = $TeamId
                    }
                }
                project = @{
                    data = @{
                        type = "projects"
                        id = $ProjectId
                    }
                }
            }
        }
    }


    $requestBody = $body | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Project '$ProjectId'", "Add team access for team '$TeamId'")) {
        Write-Verbose "Adding team '$TeamId' access to project: $ProjectId"
        return Invoke-TfcApi -Uri "/team-projects" -Method POST -Body $requestBody
    }
}
