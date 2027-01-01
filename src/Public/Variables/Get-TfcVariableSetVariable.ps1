<#
.SYNOPSIS
    Gets variables from a variable set
.DESCRIPTION
    Retrieves variables from a variable set. Can list all variables or get a specific variable by ID.
.PARAMETER VariableSetId
    The variable set ID
.PARAMETER VariableId
    Optional variable ID to get a specific variable
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcVariableSetVariable -VariableSetId "varset-abc123"
.EXAMPLE
    Get-TfcVariableSetVariable -VariableSetId "varset-abc123" -VariableId "var-xyz789"
#>
function Get-TfcVariableSetVariable {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$VariableSetId,
        [Parameter(Mandatory = $false)]
        [string]$VariableId,
        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcConnection

    if ($VariableId) {
        Write-Verbose "Getting variable: $VariableId from variable set: $VariableSetId"
        return Invoke-TfcApi -Uri "/varsets/$VariableSetId/relationships/vars/$VariableId" -Method GET
    } else {
        Write-Verbose "Listing all variables in variable set: $VariableSetId"
        return Invoke-TfcApi -Uri "/varsets/$VariableSetId/relationships/vars" -Method GET -AllPages:$AllPages
    }
}
