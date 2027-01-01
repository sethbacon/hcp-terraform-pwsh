<#
.SYNOPSIS
    Creates a metrics token
.DESCRIPTION
    Creates a token with which a monitoring tool can read from the Metrics Service.
    Only the answer to this request contains the token (data.attributes.token).
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The name of the token
.PARAMETER ExpiresAt
    When the token expires
.EXAMPLE
    $token = New-TfcMetricsToken -Organization "my-org" -Name "grafana"
    $token.data.attributes.token
#>
function New-TfcMetricsToken {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [datetime]$ExpiresAt
    )

    $attributes = @{ name = $Name }
    if ($ExpiresAt) { $attributes['expires-at'] = $ExpiresAt.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ') }
    $body = @{ data = @{ type = 'metrics-tokens'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create metrics token: $Name")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/metrics-tokens" -Method POST -Body $body
    }
}
