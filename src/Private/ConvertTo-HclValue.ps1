<#
.SYNOPSIS
    Converts a value to HCL
.DESCRIPTION
    Texts, numbers, booleans, lists and hashtables. JSON is valid HCL, except that HCL would evaluate ${...} and %{...} in a text.
#>
function ConvertTo-HclValue {
    [OutputType([string])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [AllowNull()]
        [AllowEmptyString()]
        [AllowEmptyCollection()]
        [object]$Value
    )

    return (ConvertTo-Json -InputObject $Value -Depth 10 -Compress) -replace '([$%])(?=\{)', '$1$1'
}
