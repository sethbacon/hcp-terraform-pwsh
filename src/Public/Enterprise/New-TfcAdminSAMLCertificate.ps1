<#
.SYNOPSIS
    Adds a certificate of the identity provider
.DESCRIPTION
    Makes Terraform Enterprise trust one more certificate. Add the new one before the identity provider uses it, and delete the old one
    later. Only for site administrators of Terraform Enterprise.
.PARAMETER Name
    A name for the certificate
.PARAMETER Certificate
    The certificate as PEM text
.EXAMPLE
    New-TfcAdminSAMLCertificate -Name "Entra ID 2027" -Certificate (Get-Content ./entra.pem -Raw)
#>
function New-TfcAdminSAMLCertificate {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Certificate
    )

    $body = @{ data = @{ type = 'saml-idp-certificates'; attributes = @{ 'display-name' = $Name; cert = $Certificate } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("SAML certificate: $Name", "Trust")) {
        return Invoke-TfcApi -Uri "/admin/saml-settings/idp-certificates" -Method POST -Body $body
    }
}
