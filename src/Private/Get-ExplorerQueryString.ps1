<#
.SYNOPSIS
    Builds the query string of an explorer query
.DESCRIPTION
    Encodes the type, the sort order, the fields and the filters. A filter with more than one value, which the operator
    is_within needs, becomes one parameter for each value.
#>
function Get-ExplorerQueryString {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [hashtable[]]$Filter,

        [Parameter(Mandatory = $false)]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [string[]]$Field
    )

    $parts = @("type=$Type")
    if ($Sort) { $parts += "sort=$([uri]::EscapeDataString($Sort))" }
    if ($Field) { $parts += "fields=$([uri]::EscapeDataString($Field -join ','))" }
    for ($i = 0; $i -lt $Filter.Count; $i++) {
        # An operator without a value, such as is_empty, still needs the parameter.
        $values = @($Filter[$i].Value)
        for ($j = 0; $j -lt $values.Count; $j++) {
            $name = "filter[$i][$($Filter[$i].Field)][$($Filter[$i].Operator)][$j]"
            $parts += "$([uri]::EscapeDataString($name))=$([uri]::EscapeDataString("$($values[$j])"))"
        }
    }

    return $parts -join '&'
}
