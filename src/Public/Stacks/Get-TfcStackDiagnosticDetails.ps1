<#
.SYNOPSIS
    Gets a diagnostic of a Stack
.DESCRIPTION
    Retrieves one error or warning of a Stack configuration or deployment step. Get-TfcStackConfigurationDiagnostic and
    Get-TfcStackDeploymentStepDiagnostic list them.
.PARAMETER StackDiagnosticId
    The ID of the diagnostic
.EXAMPLE
    Get-TfcStackDiagnosticDetails -StackDiagnosticId "stf-123"
#>
function Get-TfcStackDiagnosticDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackDiagnosticId
    )

    return Invoke-TfcApi -Uri "/stack-diagnostics/$StackDiagnosticId"
}
