<#
.SYNOPSIS
    Updates an IP allowlist
.DESCRIPTION
    Updates an existing IP allowlist's name, description or scope
.PARAMETER IPAllowListId
    The IP allowlist ID
.PARAMETER Name
    New name
.PARAMETER Description
    New description
.PARAMETER EnforcementScope
    Updated enforcement scope: 'organization', 'all_agent_pools' or 'selected_agent_pools'
.EXAMPLE
    Update-TfcIPAllowList -IPAllowListId "crl-abc123" -Name "branch-offices"
.OUTPUTS
    PSCustomObject representing the updated IP allowlist
#>
function Update-TfcIPAllowList {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$IPAllowListId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [ValidateSet('organization', 'all_agent_pools', 'selected_agent_pools')]
        [string]$EnforcementScope
    )

    $attributes = @{}
    if ($PSBoundParameters.ContainsKey('Name')) { $attributes['name'] = $Name }
    if ($PSBoundParameters.ContainsKey('Description')) { $attributes['description'] = $Description }
    if ($PSBoundParameters.ContainsKey('EnforcementScope')) { $attributes['enforcement-scope'] = $EnforcementScope }

    if ($attributes.Count -eq 0) {
        throw "At least one attribute must be specified for update"
    }

    # The API refuses an update without the scope, although its documentation says that it keeps the old one then.
    if (-not $attributes.ContainsKey('enforcement-scope')) {
        $current = Invoke-TfcApi -Uri "/cidr-range-lists/$IPAllowListId" -Method GET
        $attributes['enforcement-scope'] = $current.data.attributes.'enforcement-scope'
    }

    $body = @{
        data = @{
            type = 'cidr-range-lists'
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Updating IP allowlist: $IPAllowListId"
    if ($PSCmdlet.ShouldProcess("IP Allowlist: $IPAllowListId", "Update IP allowlist")) {
        return Invoke-TfcApi -Uri "/cidr-range-lists/$IPAllowListId" -Method PATCH -Body $body
    }
}
