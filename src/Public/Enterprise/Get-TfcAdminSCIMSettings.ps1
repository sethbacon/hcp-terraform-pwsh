<#
.SYNOPSIS
    Shows the SCIM settings of Terraform Enterprise
.DESCRIPTION
    Shows whether an identity provider manages the users and groups of the whole server, and which groups make users site administrators
    and site auditors. Only for site administrators of Terraform Enterprise.
.EXAMPLE
    Get-TfcAdminSCIMSettings
#>
function Get-TfcAdminSCIMSettings {
    [CmdletBinding()]
    param()

    return Invoke-TfcApi -Uri "/admin/scim-settings"
}
