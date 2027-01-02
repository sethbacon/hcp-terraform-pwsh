<#
.SYNOPSIS
    Gets the output of a policy check
.DESCRIPTION
    Retrieves the log of Sentinel for a policy check as text. There is no output before the check has run.
.PARAMETER PolicyCheckId
    The ID of the policy check (format: polchk-xxxxx)
.EXAMPLE
    Get-TfcPolicyCheckOutput -PolicyCheckId "polchk-123"
#>
function Get-TfcPolicyCheckOutput {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicyCheckId
    )

    return Invoke-TfcApi -Uri "/policy-checks/$PolicyCheckId/output"
}
