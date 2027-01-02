<#
.SYNOPSIS
    Lists the SCIM tokens of Terraform Enterprise
.DESCRIPTION
    Shows the tokens with which an identity provider signs in to the whole server, or one of them. The tokens themselves are not in the
    answer. Only for site administrators of Terraform Enterprise.
.PARAMETER TokenId
    The ID of one token (format: at-xxxxx)
.EXAMPLE
    Get-TfcAdminSCIMToken
#>
function Get-TfcAdminSCIMToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$TokenId
    )

    return Invoke-TfcApi -Uri "/admin/scim-tokens$(if ($TokenId) { "/$TokenId" })"
}
