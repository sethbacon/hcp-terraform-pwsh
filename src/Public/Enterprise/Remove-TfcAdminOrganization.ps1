<#
.SYNOPSIS
    Deletes an organization of Terraform Enterprise
.DESCRIPTION
    Deletes an organization with all its workspaces, also when you are not a member of it. Only for site administrators of Terraform Enterprise.
.PARAMETER Organization
    The name of the organization
.EXAMPLE
    Remove-TfcAdminOrganization -Organization "my-org"
#>
function Remove-TfcAdminOrganization {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Delete as site administrator")) {
        Invoke-TfcApi -Uri "/admin/organizations/$Organization" -Method DELETE | Out-Null
        return $true
    }
}
