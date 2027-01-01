<#
.SYNOPSIS
    Stops excluding projects from a global policy set
.DESCRIPTION
    HCP Terraform then enforces the policy set in the workspaces of these projects again.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER ProjectIds
    The IDs of the projects
.EXAMPLE
    Remove-TfcPolicySetProjectExclusion -PolicySetId "polset-123" -ProjectIds "prj-123", "prj-456"
#>
function Remove-TfcPolicySetProjectExclusion {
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

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Stop excluding projects")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/relationships/project-exclusions" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
