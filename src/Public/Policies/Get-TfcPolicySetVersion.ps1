<#
.SYNOPSIS
    Gets a policy set version
.DESCRIPTION
    Retrieves the status of a policy set version: pending, ingressing, ready or errored, with the error.
.PARAMETER PolicySetVersionId
    The ID of the policy set version (format: polsetver-xxxxx)
.EXAMPLE
    Get-TfcPolicySetVersion -PolicySetVersionId "polsetver-123"
#>
function Get-TfcPolicySetVersion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetVersionId
    )

    return Invoke-TfcApi -Uri "/policy-set-versions/$PolicySetVersionId"
}
