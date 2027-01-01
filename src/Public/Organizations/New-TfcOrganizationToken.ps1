<#
.SYNOPSIS
    Creates an organization token
.DESCRIPTION
    Creates the API token of an organization, or its audit trails token. An organization has one of each: a new one replaces
    the old one, which stops working at once. Get-TfcOrganizationToken shows whether there is one.
.PARAMETER Organization
    The organization name
.PARAMETER ExpiredAt
    Optional expiration date (RFC3339 format)
.PARAMETER AuditTrails
    Create the audit trails token, which can only read the audit trails, in place of the API token
.EXAMPLE
    New-TfcOrganizationToken -Organization "my-org"
.EXAMPLE
    New-TfcOrganizationToken -Organization "my-org" -AuditTrails -ExpiredAt "2027-12-31T00:00:00Z"
.OUTPUTS
    PSCustomObject representing the created token (includes token value)
#>
function New-TfcOrganizationToken {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [string]$ExpiredAt,

        [Parameter(Mandatory = $false)]
        [switch]$AuditTrails
    )

    $attributes = @{}
    if ($ExpiredAt) {
        $attributes['expired-at'] = $ExpiredAt
    }

    $body = @{
        data = @{
            type = "authentication-tokens"
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    $uri = "/organizations/$Organization/authentication-token"
    $kind = 'organization token'
    if ($AuditTrails) {
        $uri += '?token=audit-trails'
        $kind = 'audit trails token'
    }

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create $kind")) {
        Write-Verbose "Creating $kind for: $Organization"
        $result = Invoke-TfcApi -Uri $uri -Method POST -Body $body

        Write-Warning "Save the token value from the response - it will not be shown again!"
        return $result
    }
}
