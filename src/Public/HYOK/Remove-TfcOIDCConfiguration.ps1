<#
.SYNOPSIS
    Deletes an OIDC configuration
.DESCRIPTION
    Deletes an OIDC configuration. HYOK configurations that use it can no longer reach their key.
.PARAMETER OidcConfigurationId
    The ID of the OIDC configuration
.EXAMPLE
    Remove-TfcOIDCConfiguration -OidcConfigurationId "awsoidc-123"
#>
function Remove-TfcOIDCConfiguration {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OidcConfigurationId
    )

    if ($PSCmdlet.ShouldProcess("OIDC configuration: $OidcConfigurationId", "Delete")) {
        Invoke-TfcApi -Uri "/oidc-configurations/$OidcConfigurationId" -Method DELETE | Out-Null
        return $true
    }
}
