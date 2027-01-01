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
        [bool]$WorkspaceLockingAccess
    )

    Initialize-TfcConnection

    $body = @{
        data = @{
            type = "team-projects"
            attributes = @{
                access = $Access
            }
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

    # The API only accepts these with the access "custom".
    $workspaceAccess = @{}
    if ($RunsAccess) { $workspaceAccess['runs'] = $RunsAccess }
    if ($VariablesAccess) { $workspaceAccess['variables'] = $VariablesAccess }
    if ($StateVersionsAccess) { $workspaceAccess['state-versions'] = $StateVersionsAccess }
    if ($SentinelMocksAccess) { $workspaceAccess['sentinel-mocks'] = $SentinelMocksAccess }
    if ($PSBoundParameters.ContainsKey('WorkspaceLockingAccess')) { $workspaceAccess['locking'] = $WorkspaceLockingAccess }
    if ($workspaceAccess.Count -gt 0) { $body.data.attributes.'workspace-access' = $workspaceAccess }

    $requestBody = $body | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Project '$ProjectId'", "Add team access for team '$TeamId'")) {
        Write-Verbose "Adding team '$TeamId' access to project: $ProjectId"
        return Invoke-TfcApi -Uri "/team-projects" -Method POST -Body $requestBody
    }
}
