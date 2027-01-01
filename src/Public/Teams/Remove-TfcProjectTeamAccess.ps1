<#
.SYNOPSIS
    Removes team access from a project
.DESCRIPTION
    Removes a team's access to a project by deleting the team-project relationship
.PARAMETER TeamProjectId
    The team project relationship ID to remove
.EXAMPLE
    Remove-TfcProjectTeamAccess -TeamProjectId "tprj-abc123"
#>
function Remove-TfcProjectTeamAccess {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TeamProjectId
    )

    Initialize-TfcConnection

    if ($PSCmdlet.ShouldProcess("Team Project Access '$TeamProjectId'", "Remove access")) {
        Write-Verbose "Removing team project access: $TeamProjectId"
        Invoke-TfcApi -Uri "/team-projects/$TeamProjectId" -Method DELETE | Out-Null
        return $true
    }
}
