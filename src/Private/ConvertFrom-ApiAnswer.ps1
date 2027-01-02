<#
.SYNOPSIS
    Makes an object of an answer that PowerShell left as text
.DESCRIPTION
    PowerShell returns the text of an answer that an object cannot hold, such as the results of a policy
    check, where a name is empty. A hashtable can hold it, and its properties are read in the same way.
#>
function ConvertFrom-ApiAnswer {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [AllowNull()]
        [AllowEmptyString()]
        [object]$Answer
    )

    if ($Answer -is [string] -and $Answer -match '^\{.*\}\s*$') { return $Answer | ConvertFrom-Json -AsHashtable }
    return $Answer
}
