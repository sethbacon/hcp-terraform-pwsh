<#
.SYNOPSIS
    Sets how long Terraform Enterprise keeps data
.DESCRIPTION
    Makes Terraform Enterprise delete old state versions, configuration versions and run data of a workspace, an organization, or all
    organizations. It replaces the policy from before: kinds of data that are not given are kept. Only in Terraform Enterprise.
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER Organization
    The name of the organization
.PARAMETER SiteWide
    The setting for all organizations. Only for site administrators
.PARAMETER StateVersionDays
    Delete state versions after this number of days
.PARAMETER StateVersionsToKeep
    Always keep this number of the latest state versions of a workspace
.PARAMETER ConfigurationVersionDays
    Delete configuration versions after this number of days
.PARAMETER ConfigurationVersionsToKeep
    Always keep this number of the latest configuration versions of a workspace
.PARAMETER RunDataDays
    Delete the data and logs of plans, applies and assessments after this number of days
.PARAMETER RunsToKeep
    Always keep the data of this number of the latest runs of a workspace
.PARAMETER KeepAll
    Delete nothing, whatever the policy of the organization or of all organizations says. Not together with -SiteWide
.EXAMPLE
    Set-TfcDataRetentionPolicy -WorkspaceId "ws-abc123" -StateVersionDays 90 -StateVersionsToKeep 10
.EXAMPLE
    Set-TfcDataRetentionPolicy -Organization "my-org" -RunDataDays 30 -ConfigurationVersionDays 30
.EXAMPLE
    Set-TfcDataRetentionPolicy -WorkspaceId "ws-abc123" -KeepAll
#>
function Set-TfcDataRetentionPolicy {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Workspace')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Workspace')]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Organization')]
        [string]$Organization,

        [Parameter(Mandatory = $true, ParameterSetName = 'Site')]
        [switch]$SiteWide,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$StateVersionDays,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$StateVersionsToKeep,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$ConfigurationVersionDays,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$ConfigurationVersionsToKeep,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$RunDataDays,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$RunsToKeep,

        [Parameter(Mandatory = $false)]
        [switch]$KeepAll
    )

    $uri = Get-DataRetentionPolicyUri -WorkspaceId $WorkspaceId -Organization $Organization -SiteWide:$SiteWide
    $target = if ($SiteWide) { 'All organizations' } else { "$($PSCmdlet.ParameterSetName): $WorkspaceId$Organization" }

    $kinds = @(
        @{ name = 'state-versions'; delete = 'delete-state-versions'; days = 'StateVersionDays'; keep = 'StateVersionsToKeep' }
        @{ name = 'configuration-versions'; delete = 'delete-configuration-versions'; days = 'ConfigurationVersionDays'; keep = 'ConfigurationVersionsToKeep' }
        @{ name = 'run-data'; delete = 'delete-run-data-and-logs'; days = 'RunDataDays'; keep = 'RunsToKeep' }
    )
    $given = @($kinds | Where-Object { $PSBoundParameters.ContainsKey($_.days) -or $PSBoundParameters.ContainsKey($_.keep) })
    if ($KeepAll -and $given) { throw 'Use -KeepAll alone, or say what to delete' }
    if ($KeepAll -and $SiteWide) { throw 'For all organizations, remove the policy instead: Remove-TfcDataRetentionPolicy -SiteWide' }
    if (-not $KeepAll -and -not $given) { throw 'Say what to delete, such as -StateVersionDays 90, or use -KeepAll' }

    # All values are sent, so that nothing of an earlier policy stays.
    $attributes = @{}
    foreach ($kind in $(if (-not $KeepAll) { $kinds })) {
        $age = $(if ($kind.name -eq 'run-data') { 'run-data-and-logs' } else { $kind.name }) + '-delete-after-n-days'
        $attributes[$kind.delete] = $kind -in $given
        $attributes[$age] = $PSBoundParameters[$kind.days]
        $attributes["$($kind.name)-keep-latest-count"] = [int]$PSBoundParameters[$kind.keep]
    }
    $type = if ($KeepAll) { 'data-retention-policy-dont-deletes' } else { 'data-retention-policy-delete-olders' }
    $body = @{ data = @{ type = $type; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess($target, 'Set the data retention policy')) {
        return Invoke-TfcApi -Uri $uri -Method POST -Body $body
    }
}
