<#
.SYNOPSIS
    Unlocks a workspace
.DESCRIPTION
    Unlocks a workspace to allow runs
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The workspace name
.EXAMPLE
    Unlock-TfcWorkspace -Organization "my-org" -Name "my-workspace"
.OUTPUTS
    PSCustomObject representing the unlocked workspace
#>
function Unlock-TfcWorkspace {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name
    )

    Write-Verbose "Unlocking workspace '$Name' in organization '$Organization'"
    $workspace = Get-TfcWorkspace -Organization $Organization -Name $Name
    return Invoke-TfcApi -Uri "/workspaces/$($workspace.data.id)/actions/unlock" -Method POST
}
