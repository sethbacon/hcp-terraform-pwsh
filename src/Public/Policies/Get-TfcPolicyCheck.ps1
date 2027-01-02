<#
.SYNOPSIS
    Gets policy checks for a run
.DESCRIPTION
    Retrieves policy check results for a Terraform run
.PARAMETER RunId
    The run ID
.PARAMETER PolicyCheckId
    Optional specific policy check ID
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcPolicyCheck -RunId "run-123"
.OUTPUTS
    PSCustomObject representing policy checks
#>
function Get-TfcPolicyCheck {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$RunId,
        [Parameter(Mandatory = $false)]
        [string]$PolicyCheckId,
        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcConnection

    if ($PolicyCheckId) {
        Write-Verbose "Getting policy check: $PolicyCheckId"
        return Invoke-TfcApi -Uri "/policy-checks/$PolicyCheckId"
    }

    if ($RunId) {
        Write-Verbose "Getting policy checks for run: $RunId"
        return Invoke-TfcApi -Uri "/runs/$RunId/policy-checks" -AllPages:$AllPages
    }

    throw "Either RunId or PolicyCheckId must be specified"
}
