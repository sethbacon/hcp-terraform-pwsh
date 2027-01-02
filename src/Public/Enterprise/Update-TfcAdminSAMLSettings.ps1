<#
.SYNOPSIS
    Changes the SAML settings of Terraform Enterprise
.DESCRIPTION
    Sets how users sign in to the whole server with an identity provider. Wrong settings can lock users out. New-TfcAdminSAMLCertificate
    adds the certificate of the identity provider. Settings that are not given stay as they are.
    Only for site administrators of Terraform Enterprise.
.PARAMETER Enabled
    Whether users sign in with the identity provider
.PARAMETER ShowDebugDialog
    Whether a site administrator sees the answer of the identity provider when signing in
.PARAMETER ProviderType
    The kind of identity provider: entra, okta or saml
.PARAMETER SsoEndpointUrl
    The address of the identity provider for signing in
.PARAMETER SloEndpointUrl
    The address of the identity provider for signing out
.PARAMETER AttrUsername
    The name of the SAML attribute with the user name
.PARAMETER AttrGroups
    The name of the SAML attribute with the teams
.PARAMETER TeamManagementEnabled
    Whether the identity provider decides who is in which team
.PARAMETER AttrSiteAdmin
    The name of the SAML attribute that makes a user a site administrator
.PARAMETER SiteAdminRole
    The team name that makes a user a site administrator
.PARAMETER AttrSiteAuditor
    The name of the SAML attribute that makes a user a site auditor
.PARAMETER SiteAuditorRole
    The team name that makes a user a site auditor
.PARAMETER SsoApiTokenSessionTimeout
    The seconds after which a user has to sign in again to use API tokens
.PARAMETER AuthnRequestsSigned
    Whether Terraform Enterprise signs its requests
.PARAMETER WantAssertionsSigned
    Whether the identity provider has to sign its answers
.PARAMETER Certificate
    The certificate for signing requests, as PEM text
.PARAMETER PrivateKey
    The private key of the certificate, as PEM text
.PARAMETER SignatureSigningMethod
    How requests are signed: SHA1 or SHA256
.PARAMETER SignatureDigestMethod
    The digest of the signature: SHA1 or SHA256
.PARAMETER MaxMessageSizeInBytes
    The largest size of a SAML message
.EXAMPLE
    Update-TfcAdminSAMLSettings -AttrGroups "MemberOf" -SsoApiTokenSessionTimeout 1209600
#>
function Update-TfcAdminSAMLSettings {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $false)]
        [bool]$Enabled,

        [Parameter(Mandatory = $false)]
        [bool]$ShowDebugDialog,

        [Parameter(Mandatory = $false)]
        [ValidateSet('entra', 'okta', 'saml')]
        [string]$ProviderType,

        [Parameter(Mandatory = $false)]
        [string]$SsoEndpointUrl,

        [Parameter(Mandatory = $false)]
        [string]$SloEndpointUrl,

        [Parameter(Mandatory = $false)]
        [string]$AttrUsername,

        [Parameter(Mandatory = $false)]
        [string]$AttrGroups,

        [Parameter(Mandatory = $false)]
        [bool]$TeamManagementEnabled,

        [Parameter(Mandatory = $false)]
        [string]$AttrSiteAdmin,

        [Parameter(Mandatory = $false)]
        [string]$SiteAdminRole,

        [Parameter(Mandatory = $false)]
        [string]$AttrSiteAuditor,

        [Parameter(Mandatory = $false)]
        [string]$SiteAuditorRole,

        [Parameter(Mandatory = $false)]
        [int]$SsoApiTokenSessionTimeout,

        [Parameter(Mandatory = $false)]
        [bool]$AuthnRequestsSigned,

        [Parameter(Mandatory = $false)]
        [bool]$WantAssertionsSigned,

        [Parameter(Mandatory = $false)]
        [string]$Certificate,

        [Parameter(Mandatory = $false)]
        [securestring]$PrivateKey,

        [Parameter(Mandatory = $false)]
        [ValidateSet('SHA1', 'SHA256')]
        [string]$SignatureSigningMethod,

        [Parameter(Mandatory = $false)]
        [ValidateSet('SHA1', 'SHA256')]
        [string]$SignatureDigestMethod,

        [Parameter(Mandatory = $false)]
        [int]$MaxMessageSizeInBytes
    )

    $body = ConvertTo-AdminSettingBody -Parameters $PSBoundParameters -Type 'saml-settings' -Rename @{ ShowDebugDialog = 'debug' }

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Change the SAML settings')) {
        return Invoke-TfcApi -Uri '/admin/saml-settings' -Method PATCH -Body $body
    }
}
