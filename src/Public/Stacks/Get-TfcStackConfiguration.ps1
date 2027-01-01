<#
.SYNOPSIS
    Get stack configurations
.DESCRIPTION
    Lists the configurations of a stack
.PARAMETER StackId
    The ID of the stack
.EXAMPLE
    Get-TfcStackConfiguration -StackId "stack-123"
.OUTPUTS
    PSCustomObject representing stack configurations
#>
function Get-TfcStackConfiguration {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackId
    )

    try {
        Initialize-TfcConnection
        Write-Verbose "Getting configurations for stack: $StackId"
        return Invoke-TfcApi -Uri "/stacks/$StackId/stack-configurations" -Method GET
    }
    catch {
        throw "Failed to get stack configurations: $($_.Exception.Message)"
    }
}
