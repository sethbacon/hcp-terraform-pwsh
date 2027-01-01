<#
.SYNOPSIS
    Removes an organization token
.DESCRIPTION
    Deletes the API token of an organization, or its audit trails token
.PARAMETER Organization
    The organization name
.PARAMETER AuditTrails
    Delete the audit trails token in place of the API token
.EXAMPLE
    Remove-TfcOrganizationToken -Organization "my-org"
.EXAMPLE
    Remove-TfcOrganizationToken -Organization "my-org" -AuditTrails
.OUTPUTS
    None
#>
function Remove-TfcOrganizationToken {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AuditTrails
    )

    $uri = "/organizations/$Organization/authentication-token"
    $kind = 'organization token'
    if ($AuditTrails) {
        $uri += '?token=audit-trails'
        $kind = 'audit trails token'
    }

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Delete $kind")) {
        Write-Verbose "Deleting $kind for: $Organization"
        Invoke-TfcApi -Uri $uri -Method DELETE | Out-Null
        return $true
    }
}
