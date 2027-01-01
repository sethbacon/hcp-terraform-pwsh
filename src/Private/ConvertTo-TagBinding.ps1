<#
.SYNOPSIS
    Converts tags to the form of the API
.DESCRIPTION
    Each tag is a hashtable with a key and optionally a value. The API refuses null as the value, so a tag without one gets an empty text.
#>
function ConvertTo-TagBinding {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [hashtable[]]$TagBindings
    )

    foreach ($tag in $TagBindings) {
        @{ type = 'tag-bindings'; attributes = @{ key = $tag.key; value = "$($tag.value)" } }
    }
}
