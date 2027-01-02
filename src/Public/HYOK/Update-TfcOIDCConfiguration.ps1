<#
.SYNOPSIS
    Changes an OIDC configuration for your own encryption keys
.DESCRIPTION
    Changes how HCP Terraform signs in to the key management service of AWS, Azure, Google Cloud or Vault. Settings that are not given
    stay as they are. The cloud of a configuration cannot change.
.PARAMETER ConfigurationId
    The ID of the OIDC configuration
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
    The path of the JWT auth method.
.PARAMETER VaultCACertificate
    The certificate of Vault in Base64, when a public authority did not sign it
.EXAMPLE
    Update-TfcOIDCConfiguration -ConfigurationId "awsoidc-123" -RoleArn "arn:aws:iam::123456789012:role/hyok"
.EXAMPLE
    Update-TfcOIDCConfiguration -ConfigurationId "voidc-123" -VaultRole "hyok"
#>
function Update-TfcOIDCConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium', DefaultParameterSetName = 'AWS')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ConfigurationId,

        [Parameter(Mandatory = $true, ParameterSetName = 'AWS')]
        [string]$RoleArn,

        [Parameter(Mandatory = $false, ParameterSetName = 'Azure')]
        [string]$ClientId,

        [Parameter(Mandatory = $false, ParameterSetName = 'Azure')]
        [string]$SubscriptionId,

        [Parameter(Mandatory = $false, ParameterSetName = 'Azure')]
        [string]$TenantId,

        [Parameter(Mandatory = $false, ParameterSetName = 'GCP')]
        [string]$ServiceAccountEmail,

        [Parameter(Mandatory = $false, ParameterSetName = 'GCP')]
        [string]$WorkloadProviderName,

        [Parameter(Mandatory = $false, ParameterSetName = 'GCP')]
        [string]$ProjectNumber,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vault')]
        [string]$VaultAddress,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vault')]
        [string]$VaultRole,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vault')]
        [string]$VaultNamespace,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vault')]
        [string]$VaultAuthPath,

        [Parameter(Mandatory = $false, ParameterSetName = 'Vault')]
        [string]$VaultCACertificate
    )

    $names = @{
        RoleArn              = 'role-arn'
        ClientId             = 'client-id'
        SubscriptionId       = 'subscription-id'
        TenantId             = 'tenant-id'
        ServiceAccountEmail  = 'service-account-email'
        WorkloadProviderName = 'workload-provider-name'
        ProjectNumber        = 'project-number'
        VaultAddress         = 'address'
        VaultRole            = 'role'
        VaultNamespace       = 'namespace'
        VaultAuthPath        = 'auth-path'
        VaultCACertificate   = 'encoded-cacert'
    }
    $attributes = @{}
    foreach ($name in $names.Keys) {
        if ($PSBoundParameters.ContainsKey($name)) { $attributes[$names[$name]] = $PSBoundParameters[$name] }
    }

    $type = $PSCmdlet.ParameterSetName.ToLowerInvariant() + '-oidc-configurations'
    $body = @{ data = @{ type = $type; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("OIDC configuration: $ConfigurationId", "Update")) {
        return Invoke-TfcApi -Uri "/oidc-configurations/$ConfigurationId" -Method PATCH -Body $body
    }
}
