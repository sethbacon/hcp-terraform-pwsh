<#
.SYNOPSIS
    Checks a certificate before it is added
.DESCRIPTION
    Shows whether Terraform Enterprise can read a certificate and whether it has expired (data.attributes.is-valid). Nothing is saved.
    Only for site administrators of Terraform Enterprise.
.PARAMETER Certificate
    The certificate as PEM text
.EXAMPLE
    (Test-TfcAdminSAMLCertificate -Certificate (Get-Content ./entra.pem -Raw)).data.attributes
#>
function Test-TfcAdminSAMLCertificate {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Certificate
    )

    $body = @{ data = @{ type = 'saml-cert-validations'; attributes = @{ cert = $Certificate } } } | ConvertTo-Json -Depth 10
    return Invoke-TfcApi -Uri '/admin/saml-settings/actions/cert-validation' -Method POST -Body $body
}
