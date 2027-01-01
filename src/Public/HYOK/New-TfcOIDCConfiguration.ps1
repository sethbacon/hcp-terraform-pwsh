<#
.SYNOPSIS
    Creates an OIDC configuration for your own encryption keys
.DESCRIPTION
    Describes how HCP Terraform signs in to the key management service of AWS, Azure, Google Cloud or Vault. New-TfcHYOKConfiguration
    needs the ID of the result. Hold your own key (HYOK) needs an entitlement of the organization.
.PARAMETER Organization
    The organization name
.PARAMETER RoleArn
    The AWS role to assume
.PARAMETER ClientId
    The client ID of the Entra ID application
.PARAMETER SubscriptionId
    The ID of the Azure subscription
.PARAMETER TenantId
    The tenant ID of the Entra ID application
.PARAMETER ServiceAccountEmail
    The Google Cloud service account
.PARAMETER WorkloadProviderName
    The full path of the workload identity provider: projects/<number>/locations/global/workloadIdentityPools/<pool>/providers/<provider>
.PARAMETER ProjectNumber
    The number of the Google Cloud project
.PARAMETER VaultAddress
    The address of Vault
.PARAMETER VaultRole
    The role in the JWT auth method of Vault
.PARAMETER VaultNamespace
    The namespace of the JWT auth method
.PARAMETER VaultAuthPath
    The path of the JWT auth method. The default is jwt
.PARAMETER VaultCACertificate
    The certificate of Vault in Base64, when a public authority did not sign it
.EXAMPLE
    New-TfcOIDCConfiguration -Organization "my-org" -RoleArn "arn:aws:iam::123456789012:role/hyok"
.EXAMPLE
    New-TfcOIDCConfiguration -Organization "my-org" -VaultAddress "https://vault.example.com" -VaultRole "hyok" -VaultNamespace "admin"
#>
function New-TfcOIDCConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium', DefaultParameterSetName = 'AWS')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true, ParameterSetName = 'AWS')]
        [string]$RoleArn,

        [Parameter(Mandatory = $true, ParameterSetName = 'Azure')]
        [string]$ClientId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Azure')]
        [string]$SubscriptionId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Azure')]
        [string]$TenantId,

        [Parameter(Mandatory = $true, ParameterSetName = 'GCP')]
        [string]$ServiceAccountEmail,

        [Parameter(Mandatory = $true, ParameterSetName = 'GCP')]
        [string]$WorkloadProviderName,

        [Parameter(Mandatory = $true, ParameterSetName = 'GCP')]
        [string]$ProjectNumber,

        [Parameter(Mandatory = $true, ParameterSetName = 'Vault')]
        [string]$VaultAddress,

        [Parameter(Mandatory = $true, ParameterSetName = 'Vault')]
        [string]$VaultRole,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vault')]
        [string]$VaultNamespace,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vault')]
        [string]$VaultAuthPath,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vault')]
        [string]$VaultCACertificate
    )

    $attributes = switch ($PSCmdlet.ParameterSetName) {
        'AWS' { @{ 'role-arn' = $RoleArn } }
        'Azure' { @{ 'client-id' = $ClientId; 'subscription-id' = $SubscriptionId; 'tenant-id' = $TenantId } }
        'GCP' { @{ 'service-account-email' = $ServiceAccountEmail; 'workload-provider-name' = $WorkloadProviderName; 'project-number' = $ProjectNumber } }
        'Vault' { @{ address = $VaultAddress; role = $VaultRole } }
    }
    if ($VaultNamespace) { $attributes['namespace'] = $VaultNamespace }
    if ($VaultAuthPath) { $attributes['auth-path'] = $VaultAuthPath }
    if ($VaultCACertificate) { $attributes['encoded-cacert'] = $VaultCACertificate }

    $type = $PSCmdlet.ParameterSetName.ToLowerInvariant() + '-oidc-configurations'
    $body = @{ data = @{ type = $type; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create OIDC configuration for $($PSCmdlet.ParameterSetName)")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/oidc-configurations" -Method POST -Body $body
    }
}
