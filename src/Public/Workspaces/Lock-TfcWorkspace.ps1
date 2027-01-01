<#
.SYNOPSIS
    Locks a workspace
.DESCRIPTION
    Locks a workspace to prevent runs
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The workspace name
.PARAMETER Reason
    Optional reason for locking the workspace
.EXAMPLE
    Lock-TfcWorkspace -Organization "my-org" -Name "my-workspace" -Reason "Maintenance"
.OUTPUTS
    PSCustomObject representing the locked workspace
#>
function Lock-TfcWorkspace {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Reason = "Locked via API"
    )

    $body = @{
        reason = $Reason
    } | ConvertTo-Json

    if ($PSCmdlet.ShouldProcess("Workspace: $Organization/$Name", "Lock")) {
        Write-Verbose "Locking workspace '$Name' in organization '$Organization'"
        $workspace = Get-TfcWorkspace -Organization $Organization -Name $Name
        return Invoke-TfcApi -Uri "/workspaces/$($workspace.data.id)/actions/lock" -Method POST -Body $body
    }
}
