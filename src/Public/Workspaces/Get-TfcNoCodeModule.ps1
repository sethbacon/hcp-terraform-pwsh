<#
.SYNOPSIS
    Get no-code module information
.DESCRIPTION
    Retrieves information about a no-code module
.PARAMETER NoCodeModuleId
    The ID of the no-code module (format: ncm-xxxxx)
.PARAMETER Include
    Related objects to add to the answer, under included
.EXAMPLE
    Get-TfcNoCodeModule -NoCodeModuleId ncm-abc123
#>
function Get-TfcNoCodeModule {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$NoCodeModuleId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('variable_options')]
        [string[]]$Include
    )

    Initialize-TfcConnection
    Write-Verbose "Getting no-code module: $NoCodeModuleId"
    return Invoke-TfcApi -Uri "/no-code-modules/$NoCodeModuleId$(ConvertTo-FilterQuery @{ include = $Include })" -Method GET
}
