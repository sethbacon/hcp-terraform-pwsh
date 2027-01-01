<#
.SYNOPSIS
    Converts the filters of a saved explorer view to the form of the API
.DESCRIPTION
    Each filter is a hashtable with the keys Field, Operator and Value. The API wants { field: { operator: [values] } }.
    Its page about saved views shows another form, which the API refuses as malformed.
#>
function ConvertTo-ExplorerFilter {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [hashtable[]]$Filter
    )

    foreach ($item in $Filter) {
        @{ $item.Field = @{ $item.Operator = @($item.Value | ForEach-Object { "$_" }) } }
    }
}
