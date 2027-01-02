<#
.SYNOPSIS
    Turns SCIM on for Terraform Enterprise
.DESCRIPTION
    Lets an identity provider manage the users and groups of the whole server. SAML sign-on must already be on.
    Only for site administrators of Terraform Enterprise.
.EXAMPLE
    Enable-TfcAdminSCIM
#>
function Enable-TfcAdminSCIM {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param()

    $body = @{ data = @{ type = 'scim-settings'; attributes = @{ enabled = $true } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Terraform Enterprise", "Turn SCIM on")) {
        return Invoke-TfcApi -Uri "/admin/scim-settings" -Method PATCH -Body $body
    }
}
