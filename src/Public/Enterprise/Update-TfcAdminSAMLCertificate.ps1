<#
.SYNOPSIS
    Changes a certificate of the identity provider
.DESCRIPTION
    Renames a certificate of the identity provider, or replaces it. Only for site administrators of Terraform Enterprise.
.PARAMETER CertificateId
    The ID of the certificate (format: idpc-xxxxx)
.PARAMETER Name
    The new name
.PARAMETER Certificate
    The new certificate as PEM text
.EXAMPLE
    Update-TfcAdminSAMLCertificate -CertificateId "idpc-abc123" -Name "Entra ID, old"
#>
function Update-TfcAdminSAMLCertificate {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$CertificateId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Certificate
    )

    $attributes = @{}
    if ($PSBoundParameters.ContainsKey('Name')) { $attributes['display-name'] = $Name }
    if ($PSBoundParameters.ContainsKey('Certificate')) { $attributes['cert'] = $Certificate }
    if ($attributes.Count -eq 0) { throw 'At least one of -Name and -Certificate must be specified' }
    $body = @{ data = @{ type = 'saml-idp-certificates'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("SAML certificate: $CertificateId", 'Change')) {
        return Invoke-TfcApi -Uri "/admin/saml-settings/idp-certificates/$CertificateId" -Method PATCH -Body $body
    }
}
