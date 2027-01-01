<#
.SYNOPSIS
    Tests an unpersisted HYOK configuration
.DESCRIPTION
    Tests connectivity for a Hold Your Own Key (HYOK) configuration before saving it.
    This allows validating the configuration parameters without creating the resource.
.PARAMETER Organization
    The name of the organization
.PARAMETER Name
    The name of the HYOK configuration
.PARAMETER KekId
    The name or identifier of the key encryption key in your key management service
.PARAMETER AgentPoolId
    The ID of the agent pool that reaches the key management service
.PARAMETER OidcConfigurationType
    The key management service of the OIDC configuration: 'aws', 'azure', 'gcp' or 'vault'
.PARAMETER OidcConfiguration
    The attributes of the OIDC configuration, for example address, role and namespace for Vault
.PARAMETER KmsOptions
    Additional options of some key management services, for example key_region for AWS
.EXAMPLE
    Test-TfcHYOKConfigurationNew -Organization "my-org" -Name "prod-key" -KekId "my-key" -AgentPoolId "apool-abc123" -OidcConfigurationType "vault" -OidcConfiguration @{ address = "https://vault.example.com:8200"; role = "hyok"; namespace = "admin" }
.OUTPUTS
    PSCustomObject representing the test result
#>
function Test-TfcHYOKConfigurationNew {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$KekId,

        [Parameter(Mandatory = $true)]
        [string]$AgentPoolId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('aws', 'azure', 'gcp', 'vault')]
        [string]$OidcConfigurationType,

        [Parameter(Mandatory = $true)]
        [hashtable]$OidcConfiguration,

        [Parameter(Mandatory = $false)]
        [hashtable]$KmsOptions = @{}
    )

    $organizationData = @{ data = @{ type = "organizations"; id = $Organization } }
    $body = @{
        'hyok-configuration' = @{
            data = @{
                type          = "hyok-configurations"
                attributes    = @{
                    name          = $Name
                    primary       = $false
                    'kek-id'      = $KekId
                    'kms-options' = $KmsOptions
                }
                relationships = @{
                    organization = $organizationData
                    'agent-pool' = @{ data = @{ type = "agent-pools"; id = $AgentPoolId } }
                }
            }
        }
        'oidc-configuration' = @{
            data = @{
                type          = "$OidcConfigurationType-oidc-configurations"
                attributes    = $OidcConfiguration
                relationships = @{ organization = $organizationData }
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Test HYOK configuration: $Name")) {
        Write-Verbose "Testing unpersisted HYOK configuration for organization: $Organization"
        return Invoke-TfcApi -Uri "/organizations/$Organization/hyok-configurations/test" -Method POST -Body $body
    }
}
