<#
.SYNOPSIS
    Assigns a provider set to projects
.DESCRIPTION
    Adds projects to a provider set. The ones that it has already stay.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProviderSetId
    The ID of the provider set (format: provset-xxxxx)
.PARAMETER ProjectIds
    The IDs of the projects
.EXAMPLE
    Set-TfcProviderSetProject -ProviderSetId "provset-123" -ProjectIds "prj-1", "prj-2"
#>
function Set-TfcProviderSetProject {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProviderSetId,

        [Parameter(Mandatory = $true)]
        [string[]]$ProjectIds
    )

    $body = @{
        data = @($ProjectIds | ForEach-Object { @{ type = 'projects'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Provider set: $ProviderSetId", "Assign to projects")) {
        Invoke-TfcApi -Uri "/provider-sets/$ProviderSetId/relationships/projects" -Method POST -Body $body | Out-Null
        return $true
    }
}
