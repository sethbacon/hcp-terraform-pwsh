<#
.SYNOPSIS
    Replaces the key that signs workload tokens
.DESCRIPTION
    Terraform Enterprise signs the tokens of dynamic provider credentials with this key. It changes the
    key every 90 days itself, so this is only for a key that somebody else may have. Then use Clear-TfcAdminOldOIDCKey. Only for site administrators of Terraform Enterprise.
.EXAMPLE
    Reset-TfcAdminOIDCKey
#>
function Reset-TfcAdminOIDCKey {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param()

    if ($PSCmdlet.ShouldProcess("Terraform Enterprise", "Replace the key that signs workload tokens")) {
        Invoke-TfcApi -Uri "/admin/oidc-settings/actions/rotate-key" -Method POST | Out-Null
        return $true
    }
}
