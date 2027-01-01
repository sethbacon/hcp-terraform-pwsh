<#
.SYNOPSIS
    Deletes a provider set
.DESCRIPTION
    Deletes a provider set. The no-code workspaces that use it lose this provider configuration.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProviderSetId
    The ID of the provider set (format: provset-xxxxx)
.EXAMPLE
    Remove-TfcProviderSet -ProviderSetId "provset-123"
#>
function Remove-TfcProviderSet {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProviderSetId
    )

    if ($PSCmdlet.ShouldProcess("Provider set: $ProviderSetId", "Delete")) {
        Invoke-TfcApi -Uri "/provider-sets/$ProviderSetId" -Method DELETE | Out-Null
        return $true
    }
}
