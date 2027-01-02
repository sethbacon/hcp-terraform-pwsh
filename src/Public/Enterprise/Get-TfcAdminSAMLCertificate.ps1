<#
.SYNOPSIS
    Lists the certificates of the identity provider
.DESCRIPTION
    Shows the certificates with which Terraform Enterprise checks the answers of the identity provider, or one of them, with the PEM text
    (cert) and the date when it expires. Only for site administrators of Terraform Enterprise.
.PARAMETER CertificateId
    The ID of one certificate (format: idpc-xxxxx)
.EXAMPLE
    (Get-TfcAdminSAMLCertificate).data.attributes | Select-Object display-name, expires-at
#>
function Get-TfcAdminSAMLCertificate {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$CertificateId
    )

    return Invoke-TfcApi -Uri "/admin/saml-settings/idp-certificates$(if ($CertificateId) { "/$CertificateId" })"
}
