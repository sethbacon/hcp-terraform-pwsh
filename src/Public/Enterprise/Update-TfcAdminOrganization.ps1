<#
.SYNOPSIS
    Changes the limits and the sharing of an organization
.DESCRIPTION
    Changes what only a site administrator can change for an organization of Terraform Enterprise. Settings that are not given stay as they
    are. Only for site administrators of Terraform Enterprise.
.PARAMETER Organization
    The name of the organization
.PARAMETER AccessBetaTools
    Whether the workspaces of the organization can use beta versions of Terraform
.PARAMETER GlobalModuleSharing
    Whether all organizations can use the modules of this one. It replaces a list of Set-TfcAdminRegistryConsumer
.PARAMETER GlobalProviderSharing
    Whether all organizations can use the providers of this one. It replaces a list of Set-TfcAdminRegistryConsumer
.PARAMETER Disabled
    $true takes all access to the organization away from its users
.PARAMETER PlanTimeout
    The longest time for a plan, such as "2h". With an empty text, the setting for all organizations applies
.PARAMETER ApplyTimeout
    The longest time for an apply, such as "24h". With an empty text, the setting for all organizations applies
.PARAMETER WorkspaceLimit
    The largest number of workspaces. 0 means no limit
.EXAMPLE
    Update-TfcAdminOrganization -Organization "my-org" -WorkspaceLimit 50 -PlanTimeout "1h"
#>
function Update-TfcAdminOrganization {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [bool]$AccessBetaTools,

        [Parameter(Mandatory = $false)]
        [bool]$GlobalModuleSharing,

        [Parameter(Mandatory = $false)]
        [bool]$GlobalProviderSharing,

        [Parameter(Mandatory = $false)]
        [bool]$Disabled,

        [Parameter(Mandatory = $false)]
        [string]$PlanTimeout,

        [Parameter(Mandatory = $false)]
        [string]$ApplyTimeout,

        [Parameter(Mandatory = $false)]
        [int]$WorkspaceLimit
    )

    $names = @{
        AccessBetaTools       = 'access-beta-tools'
        GlobalModuleSharing   = 'global-module-sharing'
        GlobalProviderSharing = 'global-provider-sharing'
        Disabled              = 'is-disabled'
        PlanTimeout           = 'plan-timeout'
        ApplyTimeout          = 'apply-timeout'
        WorkspaceLimit        = 'workspace-limit'
    }
    $attributes = @{}
    foreach ($name in $names.Keys) {
        if (-not $PSBoundParameters.ContainsKey($name)) { continue }
        $value = $PSBoundParameters[$name]
        # 0 and $false are equal to an empty text in PowerShell, so only a text can mean "no value".
        if ($value -is [string] -and -not $value) { $value = $null }
        $attributes[$names[$name]] = $value
    }
    if ($attributes.Count -eq 0) { throw 'At least one setting must be specified for the update' }
    $body = @{ data = @{ type = 'organizations'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Update as site administrator")) {
        return Invoke-TfcApi -Uri "/admin/organizations/$Organization" -Method PATCH -Body $body
    }
}
