<#
.SYNOPSIS
    Removes an announcement from Terraform Enterprise
.DESCRIPTION
    Stops showing a banner. Only for site administrators of Terraform Enterprise.
.PARAMETER BannerId
    The ID of the banner (format: ab-xxxxx)
.EXAMPLE
    Remove-TfcAdminBanner -BannerId "ab-abc123"
#>
function Remove-TfcAdminBanner {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$BannerId
    )

    if ($PSCmdlet.ShouldProcess("Banner: $BannerId", "Remove")) {
        Invoke-TfcApi -Uri "/admin/banners/$BannerId" -Method DELETE | Out-Null
        return $true
    }
}
