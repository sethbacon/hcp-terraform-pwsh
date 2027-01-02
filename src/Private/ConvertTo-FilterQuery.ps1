<#
.SYNOPSIS
    Converts filters to a query string
.DESCRIPTION
    Leaves out the filters without a value. Several values are joined with commas, and times are sent in UTC.
    A hashtable stands for tags: the API has a numbered key and value for each of them.
    Without any filter the answer is an empty text.
#>
function ConvertTo-FilterQuery {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.IDictionary]$Filters,

        # The address already has a query
        [Parameter(Mandatory = $false)]
        [switch]$Append
    )

    $parts = foreach ($filter in $Filters.GetEnumerator()) {
        $value = $filter.Value
        if ($value -is [System.Collections.IDictionary]) {
            $i = 0
            foreach ($tag in $value.GetEnumerator() | Sort-Object Key) {
                "$($filter.Key)[$i][key]=$([uri]::EscapeDataString($tag.Key))"
                if ($tag.Value) { "$($filter.Key)[$i][value]=$([uri]::EscapeDataString($tag.Value))" }
                $i++
            }
            continue
        }
        if ($value -is [bool]) { $value = "$value".ToLowerInvariant() }
        if ($value -is [datetime]) { $value = $value.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ', [cultureinfo]::InvariantCulture) }
        $value = $value -join ','
        if ($value) { "$($filter.Key)=$([uri]::EscapeDataString($value))" }
    }

    if ($parts) { return ($Append ? '&' : '?') + ($parts -join '&') }
    return ''
}
