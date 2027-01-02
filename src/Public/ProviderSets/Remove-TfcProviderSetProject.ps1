<#
.SYNOPSIS
    Removes a provider set from projects
.DESCRIPTION
    Takes projects out of a provider set.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProviderSetId
    The ID of the provider set (format: provset-xxxxx)
.PARAMETER ProjectIds
    The IDs of the projects
.EXAMPLE
    Remove-TfcProviderSetProject -ProviderSetId "provset-123" -ProjectIds "prj-1"
#>
function Remove-TfcProviderSetProject {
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

    if ($PSCmdlet.ShouldProcess("Provider set: $ProviderSetId", "Remove from projects")) {
        Invoke-TfcApi -Uri "/provider-sets/$ProviderSetId/relationships/projects" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
