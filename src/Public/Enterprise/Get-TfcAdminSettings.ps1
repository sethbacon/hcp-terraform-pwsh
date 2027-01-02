<#
.SYNOPSIS
    Shows settings of Terraform Enterprise
.DESCRIPTION
    Retrieves one kind of settings of the whole server. Passwords and keys are not in the answer. Only for site administrators of Terraform Enterprise.
.PARAMETER Type
    The kind of settings: general, cost-estimation, customization, saml, smtp or twilio
.EXAMPLE
    (Get-TfcAdminSettings -Type general).data.attributes
#>
function Get-TfcAdminSettings {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('general', 'cost-estimation', 'customization', 'saml', 'smtp', 'twilio')]
        [string]$Type
    )

    return Invoke-TfcApi -Uri "/admin/$($Type.ToLowerInvariant())-settings"
}
