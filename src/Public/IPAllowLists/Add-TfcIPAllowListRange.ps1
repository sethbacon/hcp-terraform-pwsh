<#
.SYNOPSIS
    Adds CIDR ranges to an IP allowlist
.DESCRIPTION
    Adds one or more CIDR ranges to an existing IP allowlist, one request per range
.PARAMETER IPAllowListId
    The ID of the IP allowlist
.PARAMETER CidrRange
    One or more IPv4 CIDR ranges to add
.PARAMETER Description
    Optional description of the ranges
.PARAMETER Enabled
    Whether the ranges are enforced (default: true)
.EXAMPLE
    Add-TfcIPAllowListRange -IPAllowListId "crl-abc123" -CidrRange "192.168.1.0/24" -Description "Office network"
.EXAMPLE
    Add-TfcIPAllowListRange -IPAllowListId "crl-abc123" -CidrRange @("192.168.1.0/24", "10.0.0.0/8")
.OUTPUTS
    PSCustomObject for each range that was added
#>
function Add-TfcIPAllowListRange {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$IPAllowListId,

        [Parameter(Mandatory = $true)]
        [string[]]$CidrRange,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [bool]$Enabled = $true
    )

    foreach ($range in $CidrRange) {
        $attributes = @{
            range = $range
            enabled = $Enabled
        }
        if ($Description) { $attributes['description'] = $Description }

        $body = @{
            data = @{
                type = 'cidr-ranges'
                attributes = $attributes
            }
        } | ConvertTo-Json -Depth 10

        if ($PSCmdlet.ShouldProcess("IP Allowlist: $IPAllowListId", "Add CIDR range: $range")) {
            Write-Verbose "Adding CIDR range $range to IP allowlist: $IPAllowListId"
            Invoke-TfcApi -Uri "/cidr-range-lists/$IPAllowListId/relationships/cidr-ranges" -Method POST -Body $body
        }
    }
}
