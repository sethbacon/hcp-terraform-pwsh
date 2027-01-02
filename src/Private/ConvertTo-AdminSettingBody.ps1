# The body of a request that changes settings of Terraform Enterprise. Each parameter has the name of its attribute:
# ApiRateLimit is api-rate-limit. Rename has the ones whose names PowerShell uses itself, such as Host.
function ConvertTo-AdminSettingBody {
    [OutputType([string])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters,

        [Parameter(Mandatory = $true)]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [hashtable]$Rename = @{}
    )

    $other = [System.Management.Automation.Cmdlet]::CommonParameters + [System.Management.Automation.Cmdlet]::OptionalCommonParameters
    $attributes = @{}
    foreach ($name in $Parameters.Keys | Where-Object { $_ -notin $other }) {
        $value = $Parameters[$name]
        if ($value -is [securestring]) { $value = [System.Net.NetworkCredential]::new('', $value).Password }
        $attribute = if ($Rename.ContainsKey($name)) { $Rename[$name] } else { ($name -creplace '(?<=[a-z0-9])(?=[A-Z])', '-').ToLowerInvariant() }
        $attributes[$attribute] = $value
    }
    if ($attributes.Count -eq 0) { throw 'At least one setting must be specified for the update' }

    return @{ data = @{ type = $Type; attributes = $attributes } } | ConvertTo-Json -Depth 10
}
