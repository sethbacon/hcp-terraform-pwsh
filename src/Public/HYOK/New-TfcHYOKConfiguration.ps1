<#
.SYNOPSIS
    Creates a new HYOK configuration
.DESCRIPTION
    Creates a new Hold Your Own Key (HYOK) configuration for the specified organization
.PARAMETER Organization
    The name of the organization
.PARAMETER Name
    The name of the HYOK configuration
.PARAMETER KekId
    The name or identifier of the key encryption key in your key management service
.PARAMETER AgentPoolId
    The ID of the agent pool that reaches the key management service
.PARAMETER OidcConfigurationId
    The ID of the OIDC configuration that gives access to the key management service
.PARAMETER OidcConfigurationType
    The key management service of the OIDC configuration: 'aws', 'azure', 'gcp' or 'vault'
.PARAMETER KmsOptions
    Additional options of some key management services, for example key_region for AWS
.PARAMETER Primary
    Use this configuration for the encryption. Only one configuration can be the primary one.
.EXAMPLE
    New-TfcHYOKConfiguration -Organization "my-org" -Name "prod-key" -KekId "my-key" -AgentPoolId "apool-abc123" -OidcConfigurationId "voidc-abc123" -OidcConfigurationType "vault"
.OUTPUTS
    PSCustomObject representing the created HYOK configuration
#>
function New-TfcHYOKConfiguration {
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
        [string]$OidcConfigurationId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('aws', 'azure', 'gcp', 'vault')]
        [string]$OidcConfigurationType,

        [Parameter(Mandatory = $false)]
        [hashtable]$KmsOptions = @{},

        [switch]$Primary
    )

    $body = @{
        data = @{
            type          = "hyok-configurations"
            attributes    = @{
                name          = $Name
                primary       = $Primary.IsPresent
                'kek-id'      = $KekId
                'kms-options' = $KmsOptions
            }
            relationships = @{
                organization         = @{ data = @{ type = "organizations"; id = $Organization } }
                'agent-pool'         = @{ data = @{ type = "agent-pools"; id = $AgentPoolId } }
                'oidc-configuration' = @{ data = @{ type = "$OidcConfigurationType-oidc-configurations"; id = $OidcConfigurationId } }
            }
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating HYOK configuration '$Name' in organization '$Organization'"

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create HYOK configuration: $Name")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/hyok-configurations" -Method POST -Body $body
    }
}
