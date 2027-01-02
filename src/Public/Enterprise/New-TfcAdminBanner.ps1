<#
.SYNOPSIS
    Shows an announcement on all pages of Terraform Enterprise
.DESCRIPTION
    Puts a banner on all pages, now or at a given time. There can only be one: delete the old one first. Only for site administrators of Terraform Enterprise.
.PARAMETER Title
    The heading, up to 100 characters
.PARAMETER Body
    The text, up to 500 characters. It can have HTML
.PARAMETER Style
    How the banner looks: info, warning or critical
.PARAMETER SignedInOnly
    Do not show the banner on the sign-in page
.PARAMETER PublishAt
    Show the banner from this time on. It needs -ExpireAt, too
.PARAMETER ExpireAt
    Show the banner until this time. It needs -PublishAt, too
.EXAMPLE
    New-TfcAdminBanner -Title "Maintenance" -Body "No runs on Saturday." -Style warning
.EXAMPLE
    New-TfcAdminBanner -Title "Maintenance" -Body "No runs now." -PublishAt "2027-02-06 08:00" -ExpireAt "2027-02-06 12:00"
#>
function New-TfcAdminBanner {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Title,

        [Parameter(Mandatory = $true)]
        [string]$Body,

        [Parameter(Mandatory = $false)]
        [ValidateSet('info', 'warning', 'critical')]
        [string]$Style = 'info',

        [Parameter(Mandatory = $false)]
        [switch]$SignedInOnly,

        [Parameter(Mandatory = $false)]
        [datetime]$PublishAt,

        [Parameter(Mandatory = $false)]
        [datetime]$ExpireAt
    )

    if ($PSBoundParameters.ContainsKey('PublishAt') -ne $PSBoundParameters.ContainsKey('ExpireAt')) { throw 'Give -PublishAt and -ExpireAt together' }
    $attributes = @{ title = $Title; body = $Body; style = $Style; audience = $(if ($SignedInOnly) { 'authenticated_only' } else { 'all_users' }) }
    if ($PSBoundParameters.ContainsKey('PublishAt')) {
        $attributes['scheduled-publish-at'] = $PublishAt.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        $attributes['scheduled-expire-at'] = $ExpireAt.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        $attributes['timezone'] = 'UTC'
    }
    $request = @{ data = @{ type = 'admin-banners'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Banner: $Title", 'Show to all users')) {
        return Invoke-TfcApi -Uri '/admin/banners' -Method POST -Body $request
    }
}
