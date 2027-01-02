<#
.SYNOPSIS
    Deletes a SCIM token of Terraform Enterprise
.DESCRIPTION
    Deletes a token with which an identity provider signs in to the whole server. Only for site administrators of Terraform Enterprise.
.PARAMETER TokenId
    The ID of the token (format: at-xxxxx)
.EXAMPLE
    Remove-TfcAdminSCIMToken -TokenId "at-abc123"
#>
function Remove-TfcAdminSCIMToken {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TokenId
    )

    if ($PSCmdlet.ShouldProcess("SCIM token: $TokenId", "Delete")) {
        Invoke-TfcApi -Uri "/admin/scim-tokens/$TokenId" -Method DELETE | Out-Null
        return $true
    }
}
