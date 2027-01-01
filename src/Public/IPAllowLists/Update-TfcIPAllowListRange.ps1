<#
.SYNOPSIS
    Updates a CIDR range of an IP allowlist
.DESCRIPTION
    Changes the range, the description or the enforcement of a CIDR range
.PARAMETER CidrRangeId
    The ID of the CIDR range
.PARAMETER CidrRange
    The new IPv4 CIDR range
.PARAMETER Description
    The new description
.PARAMETER Enabled
    Whether the range is enforced
.EXAMPLE
    Update-TfcIPAllowListRange -CidrRangeId "cidr-abc123" -CidrRange "10.0.0.0/16"
.EXAMPLE
    Update-TfcIPAllowListRange -CidrRangeId "cidr-abc123" -Enabled $false
.OUTPUTS
    PSCustomObject representing the updated CIDR range
#>
function Update-TfcIPAllowListRange {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$CidrRangeId,

        [Parameter(Mandatory = $false)]
        [string]$CidrRange,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [bool]$Enabled
    )

    $attributes = @{}
    if ($PSBoundParameters.ContainsKey('CidrRange')) { $attributes['range'] = $CidrRange }
    if ($PSBoundParameters.ContainsKey('Description')) { $attributes['description'] = $Description }
    if ($PSBoundParameters.ContainsKey('Enabled')) { $attributes['enabled'] = $Enabled }

    if ($attributes.Count -eq 0) {
        throw "At least one attribute must be specified for update"
    }

    $body = @{
        data = @{
            type = 'cidr-ranges'
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Updating CIDR range: $CidrRangeId"

    if ($PSCmdlet.ShouldProcess("CIDR Range: $CidrRangeId", "Update CIDR range")) {
        return Invoke-TfcApi -Uri "/cidr-ranges/$CidrRangeId" -Method PATCH -Body $body
    }
}
