<#
.SYNOPSIS
    Get stack configurations
.DESCRIPTION
    Lists the configurations of a stack
.PARAMETER StackId
    The ID of the stack
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcStackConfiguration -StackId "stack-123"
.OUTPUTS
    PSCustomObject representing stack configurations
#>
function Get-TfcStackConfiguration {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    try {
        Initialize-TfcConnection
        Write-Verbose "Getting configurations for stack: $StackId"
        return Invoke-TfcApi -Uri "/stacks/$StackId/stack-configurations" -Method GET -AllPages:$AllPages
    }
    catch {
        throw "Failed to get stack configurations: $($_.Exception.Message)"
    }
}
