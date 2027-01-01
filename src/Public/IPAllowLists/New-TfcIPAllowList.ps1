<#
.SYNOPSIS
    Creates an IP allowlist (CIDR range list)
.DESCRIPTION
    Creates a new IP allowlist in an organization to scope access by source IP
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The allowlist name
.PARAMETER Description
    Optional description
.PARAMETER EnforcementScope
    Where the allowlist is enforced: 'organization', 'all_agent_pools' or 'selected_agent_pools'.
    An allowlist for the organization blocks every address that it does not contain.
.EXAMPLE
    New-TfcIPAllowList -Organization "my-org" -Name "office-network" -EnforcementScope "selected_agent_pools" -Description "Corporate office IPs"
.OUTPUTS
    PSCustomObject representing the created IP allowlist
#>
function New-TfcIPAllowList {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $true)]
        [ValidateSet('organization', 'all_agent_pools', 'selected_agent_pools')]
        [string]$EnforcementScope
    )

    $attributes = @{
        name = $Name
        'enforcement-scope' = $EnforcementScope
    }

    if ($Description) {
        $attributes['description'] = $Description
    }

    $body = @{
        data = @{
            type = 'cidr-range-lists'
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating IP allowlist '$Name' in organization '$Organization'"
    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create IP allowlist: $Name")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/cidr-range-lists" -Method POST -Body $body
    }
}
