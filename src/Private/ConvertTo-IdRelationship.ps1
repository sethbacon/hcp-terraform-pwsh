<#
.SYNOPSIS
    Converts parameters with IDs to relationships of the API
.DESCRIPTION
    Names has the relationship and the type of its objects for each parameter. Parameters that are not given are left out, and an
    empty list removes every object from the relationship.
#>
function ConvertTo-IdRelationship {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters,

        [Parameter(Mandatory = $true)]
        [hashtable]$Names
    )

    $relationships = @{}
    foreach ($name in $Names.Keys) {
        if (-not $Parameters.ContainsKey($name)) { continue }
        $relationship, $type = $Names[$name]
        $relationships[$relationship] = @{ data = @($Parameters[$name] | ForEach-Object { @{ type = $type; id = $_ } }) }
    }
    return $relationships
}
