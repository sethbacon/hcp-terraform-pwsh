<#
.SYNOPSIS
    Excludes projects from a global policy set
.DESCRIPTION
    HCP Terraform then does not enforce the policy set in the workspaces of these projects.
    Show-TfcPolicySet -Include project_exclusions lists them.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER ProjectIds
    The IDs of the projects
.EXAMPLE
    Add-TfcPolicySetProjectExclusion -PolicySetId "polset-123" -ProjectIds "prj-123", "prj-456"
#>
function Add-TfcPolicySetProjectExclusion {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetId,

        [Parameter(Mandatory = $true)]
        [string[]]$ProjectIds
    )

    $body = @{
        data = @($ProjectIds | ForEach-Object { @{ type = 'projects'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Exclude projects")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/relationships/project-exclusions" -Method POST -Body $body | Out-Null
        return $true
    }
}
