<#
.SYNOPSIS
    Deletes a certificate of the identity provider
.DESCRIPTION
    Makes Terraform Enterprise stop trusting a certificate. While SAML is on, the last certificate cannot be deleted. Only for site administrators of Terraform Enterprise.
.PARAMETER CertificateId
    The ID of the certificate (format: idpc-xxxxx)
.EXAMPLE
    Remove-TfcAdminSAMLCertificate -CertificateId "idpc-abc123"
#>
function Remove-TfcAdminSAMLCertificate {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$CertificateId
    )

    if ($PSCmdlet.ShouldProcess("SAML certificate: $CertificateId", "Delete")) {
        Invoke-TfcApi -Uri "/admin/saml-settings/idp-certificates/$CertificateId" -Method DELETE | Out-Null
        return $true
    }
}
