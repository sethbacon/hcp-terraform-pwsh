<#
.SYNOPSIS
    Deletes tokens of any users
.DESCRIPTION
    Deletes up to 100 API tokens of users of Terraform Enterprise. When one of them cannot be deleted, none is. Your own token is
    refused. Only for site administrators of Terraform Enterprise.
.PARAMETER TokenIds
    The IDs of the tokens (format: at-xxxxx)
.EXAMPLE
    Remove-TfcAdminUserToken -TokenIds "at-1", "at-2"
#>
function Remove-TfcAdminUserToken {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$TokenIds
    )

    $body = @{
        data = @($TokenIds | ForEach-Object { @{ type = 'authentication-tokens'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Terraform Enterprise", "Delete $($TokenIds.Count) user tokens")) {
        Invoke-TfcApi -Uri "/admin/user-tokens" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
