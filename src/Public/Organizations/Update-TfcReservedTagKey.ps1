<#
.SYNOPSIS
    Updates a reserved tag key
.DESCRIPTION
    Updates a specific reserved tag key
.PARAMETER ReservedTagId
    The reserved tag ID
.PARAMETER Key
    The new key name
.PARAMETER DisableOverrides
    Whether workspaces have to use the value that their project has for the key
.EXAMPLE
    Update-TfcReservedTagKey -ReservedTagId "rtag-abc123" -Key "new-key-name"
.OUTPUTS
    PSCustomObject representing the updated reserved tag
#>
function Update-TfcReservedTagKey {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ReservedTagId,

        [Parameter(Mandatory = $true)]
        [string]$Key,

        [Parameter(Mandatory = $false)]
        [bool]$DisableOverrides
    )

    $attributes = @{ key = $Key }
    if ($PSBoundParameters.ContainsKey('DisableOverrides')) { $attributes['disable-overrides'] = $DisableOverrides }

    $body = @{
        data = @{
            type       = "reserved-tag-keys"
            id         = $ReservedTagId
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 5

    Write-Verbose "Updating reserved tag key: $ReservedTagId"
    if ($PSCmdlet.ShouldProcess("Reserved tag '$ReservedTagId'", "Update reserved tag key")) {
        return Invoke-TfcApi -Uri "/reserved-tag-keys/$ReservedTagId" -Method PATCH -Body $body
    }
}
