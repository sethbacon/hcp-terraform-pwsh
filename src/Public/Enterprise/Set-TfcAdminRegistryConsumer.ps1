<#
.SYNOPSIS
    Sets which organizations can use the registry of another one
.DESCRIPTION
    Shares the private modules and providers of an organization with a list of other organizations. The lists replace the ones before,
    and they turn off sharing with all organizations. Only for site administrators of Terraform Enterprise.
.PARAMETER Organization
    The name of the organization
.PARAMETER ModuleConsumers
    The names of the organizations that can use the modules. @() means none
.PARAMETER ProviderConsumers
    The names of the organizations that can use the providers. @() means none
.EXAMPLE
    Set-TfcAdminRegistryConsumer -Organization "my-org" -ModuleConsumers "team-a", "team-b" -ProviderConsumers @()
#>
function Set-TfcAdminRegistryConsumer {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [string[]]$ModuleConsumers,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [string[]]$ProviderConsumers
    )

    $body = @{
        data = @{
            type       = 'registry-partnerships'
            attributes = @{ 'module-consumers' = $ModuleConsumers; 'provider-consumers' = $ProviderConsumers }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Set who can use its registry")) {
        Invoke-TfcApi -Uri "/admin/organizations/$Organization/registry-partnerships" -Method PUT -Body $body | Out-Null
        return $true
    }
}
