<#
.SYNOPSIS
    Overrides a policy check
.DESCRIPTION
    Overrides a Sentinel policy check that failed, so that the run can go on. This is not possible when a hard-mandatory policy failed.
.PARAMETER PolicyCheckId
    The policy check ID to override
.EXAMPLE
    Set-TfcPolicyCheckOverride -PolicyCheckId "polchk-123"
.OUTPUTS
    PSCustomObject representing the overridden policy check
#>
function Set-TfcPolicyCheckOverride {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicyCheckId
    )

    Initialize-TfcConnection

    if ($PSCmdlet.ShouldProcess("Policy Check '$PolicyCheckId'", "Override")) {
        Write-Verbose "Overriding policy check: $PolicyCheckId"
        return Invoke-TfcApi -Uri "/policy-checks/$PolicyCheckId/actions/override" -Method POST
    }
}
