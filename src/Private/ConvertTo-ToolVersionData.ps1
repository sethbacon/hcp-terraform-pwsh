<#
.SYNOPSIS
    Converts the parameters of New-TfcToolVersion and Update-TfcToolVersion to the data of the request
.DESCRIPTION
    Takes the bound parameters of the function, so that only what was given is sent.
#>
function ConvertTo-ToolVersionData {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters
    )

    $names = @{
        Archs            = 'archs'
        Beta             = 'beta'
        Deprecated       = 'deprecated'
        DeprecatedReason = 'deprecated-reason'
        Enabled          = 'enabled'
        Official         = 'official'
        Version          = 'version'
    }

    $attributes = @{}
    foreach ($name in $names.Keys) {
        if ($Parameters.ContainsKey($name)) { $attributes[$names[$name]] = $Parameters[$name] }
    }
    return @{ type = "$($Parameters['Tool'].ToLowerInvariant())-versions"; attributes = $attributes }
}
