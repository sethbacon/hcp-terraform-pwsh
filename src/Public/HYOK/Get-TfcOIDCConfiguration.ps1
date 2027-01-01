<#
.SYNOPSIS
    Gets an OIDC configuration by ID
.DESCRIPTION
    Shows how HCP Terraform signs in to a key management service.
.PARAMETER OidcConfigurationId
    The ID of the OIDC configuration
.EXAMPLE
    Get-TfcOIDCConfiguration -OidcConfigurationId "awsoidc-123"
#>
function Get-TfcOIDCConfiguration {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OidcConfigurationId
    )

    return Invoke-TfcApi -Uri "/oidc-configurations/$OidcConfigurationId"
}
