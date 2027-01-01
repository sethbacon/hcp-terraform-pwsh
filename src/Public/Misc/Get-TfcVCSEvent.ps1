<#
.SYNOPSIS
    Gets the VCS events of an organization
.DESCRIPTION
    Retrieves version control system events for debugging VCS connections. Without a period,
    HCP Terraform returns the events of the last 10 days.
.PARAMETER Organization
    The organization name
.PARAMETER From
    Optional start of the period
.PARAMETER To
    Optional end of the period
.PARAMETER Level
    Optional level of the events: 'info' or 'error'
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER OAuthClientId
    Only list events of these OAuth clients
.PARAMETER Include
    Related objects to add to the answer, under included
.EXAMPLE
    Get-TfcVCSEvent -Organization "my-org" -Level "error"
.OUTPUTS
    PSCustomObject representing VCS events
#>
function Get-TfcVCSEvent {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [datetime]$From,

        [Parameter(Mandatory = $false)]
        [datetime]$To,

        [Parameter(Mandatory = $false)]
        [ValidateSet('info', 'error')]
        [string]$Level,

        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [string[]]$OAuthClientId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('oauth_client')]
        [string[]]$Include
    )

    $uri = "/organizations/$Organization/vcs-events"
    $filters = @()
    foreach ($bound in 'From', 'To') {
        if ($PSBoundParameters.ContainsKey($bound)) {
            $utc = $PSBoundParameters[$bound].ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ', [cultureinfo]::InvariantCulture)
            $filters += "filter%5B$($bound.ToLowerInvariant())%5D=$([uri]::EscapeDataString($utc))"
        }
    }
    if ($Level) { $filters += "filter%5Blevels%5D=$Level" }
    if ($OAuthClientId) { $filters += "filter%5Boauth_client_external_ids%5D=$($OAuthClientId -join ',')" }
    if ($Include) { $filters += "include=$($Include -join ',')" }
    if ($filters) { $uri += '?' + ($filters -join '&') }

    Write-Verbose "Getting VCS events for organization: $Organization"
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
