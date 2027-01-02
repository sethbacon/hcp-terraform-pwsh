<#
.SYNOPSIS
    Deletes old keys that signed workload tokens
.DESCRIPTION
    Terraform Enterprise signs the tokens of dynamic provider credentials with this key. It deletes old
    ones 30 days after a change itself, so this is only for a key that somebody else may have. Use Reset-TfcAdminOIDCKey first.
    Only for site administrators of Terraform Enterprise.
.EXAMPLE
    Clear-TfcAdminOldOIDCKey
#>
function Clear-TfcAdminOldOIDCKey {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param()

    if ($PSCmdlet.ShouldProcess("Terraform Enterprise", "Delete the old keys that signed workload tokens")) {
        Invoke-TfcApi -Uri "/admin/oidc-settings/actions/trim-key" -Method POST | Out-Null
        return $true
    }
}
