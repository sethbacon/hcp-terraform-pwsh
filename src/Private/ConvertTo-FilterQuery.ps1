<#
.SYNOPSIS
    Converts filters to a query string
.DESCRIPTION
    Leaves out the filters without a value. Several values are joined with commas, and times are sent in UTC.
    Without any filter the answer is an empty text.
#>
function ConvertTo-FilterQuery {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.IDictionary]$Filters
    )

    $parts = foreach ($filter in $Filters.GetEnumerator()) {
        $value = $filter.Value
        if ($value -is [datetime]) { $value = $value.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ', [cultureinfo]::InvariantCulture) }
        $value = $value -join ','
        if ($value) { "$($filter.Key)=$([uri]::EscapeDataString($value))" }
    }

    if ($parts) { return '?' + ($parts -join '&') }
    return ''
}
