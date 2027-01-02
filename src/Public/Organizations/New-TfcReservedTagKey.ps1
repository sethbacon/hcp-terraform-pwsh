<#
.SYNOPSIS
    Creates a reserved tag key
.DESCRIPTION
    Reserves a tag key of an organization, so that its projects and workspaces use the same key. With DisableOverrides, a
    workspace cannot change a tag with this key that it gets from its project.
.PARAMETER Organization
    The name of the organization
.PARAMETER Key
    The tag key to reserve
.PARAMETER DisableOverrides
    Whether workspaces have to use the value that their project has for the key
.EXAMPLE
    New-TfcReservedTagKey -Organization "my-org" -Key "environment" -DisableOverrides $true
.OUTPUTS
    PSCustomObject representing the created reserved tag key
#>
function New-TfcReservedTagKey {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Key,

        [Parameter(Mandatory = $false)]
        [bool]$DisableOverrides
    )

    if ($PSCmdlet.ShouldProcess("Tag key '$Key'", "Reserve tag key")) {
        $attributes = @{ key = $Key }
        if ($PSBoundParameters.ContainsKey('DisableOverrides')) { $attributes['disable-overrides'] = $DisableOverrides }
        $body = @{
            data = @{
                type = 'reserved-tag-keys'
                attributes = $attributes
            }
        } | ConvertTo-Json -Depth 10

        Write-Verbose "Reserving tag key '$Key' for organization: $Organization"

        return Invoke-TfcApi -Uri "/organizations/$Organization/reserved-tag-keys" -Method POST -Body $body
    }
}
