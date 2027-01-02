<#
.SYNOPSIS
    Changes an announcement of Terraform Enterprise
.DESCRIPTION
    Changes a banner. Settings that are not given stay as they are. Only for site administrators of Terraform Enterprise.
.PARAMETER BannerId
    The ID of the banner (format: ab-xxxxx)
.PARAMETER Title
    The new heading, up to 100 characters
.PARAMETER Body
    The new text, up to 500 characters. It can have HTML
.PARAMETER Style
    How the banner looks: info, warning or critical
.PARAMETER SignedInOnly
    $true hides the banner on the sign-in page, $false shows it there, too
.PARAMETER PublishAt
    Show the banner from this time on. It needs -ExpireAt, too
.PARAMETER ExpireAt
    Show the banner until this time. It needs -PublishAt, too
.PARAMETER RemoveSchedule
    Show the banner from now on until it is deleted
.EXAMPLE
    Update-TfcAdminBanner -BannerId "ab-abc123" -Style critical -Body "The maintenance takes longer."
#>
function Update-TfcAdminBanner {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$BannerId,

        [Parameter(Mandatory = $false)]
        [string]$Title,

        [Parameter(Mandatory = $false)]
        [string]$Body,

        [Parameter(Mandatory = $false)]
        [ValidateSet('info', 'warning', 'critical')]
        [string]$Style,

        [Parameter(Mandatory = $false)]
        [bool]$SignedInOnly,

        [Parameter(Mandatory = $false)]
        [datetime]$PublishAt,

        [Parameter(Mandatory = $false)]
        [datetime]$ExpireAt,

        [Parameter(Mandatory = $false)]
        [switch]$RemoveSchedule
    )

    if ($PSBoundParameters.ContainsKey('PublishAt') -ne $PSBoundParameters.ContainsKey('ExpireAt')) { throw 'Give -PublishAt and -ExpireAt together' }
    if ($RemoveSchedule -and $PSBoundParameters.ContainsKey('PublishAt')) { throw 'Use -RemoveSchedule without -PublishAt and -ExpireAt' }
    $attributes = @{}
    foreach ($name in 'Title', 'Body', 'Style') {
        if ($PSBoundParameters.ContainsKey($name)) { $attributes[$name.ToLowerInvariant()] = $PSBoundParameters[$name] }
    }
    if ($PSBoundParameters.ContainsKey('SignedInOnly')) { $attributes['audience'] = if ($SignedInOnly) { 'authenticated_only' } else { 'all_users' } }
    if ($PSBoundParameters.ContainsKey('PublishAt')) {
        $attributes['scheduled-publish-at'] = $PublishAt.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        $attributes['scheduled-expire-at'] = $ExpireAt.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        $attributes['timezone'] = 'UTC'
    }
    if ($RemoveSchedule) { $attributes['scheduled-publish-at'] = $attributes['scheduled-expire-at'] = $attributes['timezone'] = $null }
    if ($attributes.Count -eq 0) { throw 'At least one setting must be specified for the update' }
    $request = @{ data = @{ type = 'admin-banners'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Banner: $BannerId", 'Change')) {
        return Invoke-TfcApi -Uri "/admin/banners/$BannerId" -Method PATCH -Body $request
    }
}
