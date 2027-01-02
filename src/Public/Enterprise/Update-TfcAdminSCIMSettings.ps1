<#
.SYNOPSIS
    Changes the SCIM settings of Terraform Enterprise
.DESCRIPTION
    Pauses SCIM, or sets which groups of the identity provider make users site administrators and site auditors. Settings that are not
    given stay as they are. Only for site administrators of Terraform Enterprise.
.PARAMETER Paused
    $true stops changes by the identity provider for a while, $false continues
.PARAMETER SiteAdminGroupId
    The ID of the group whose members are site administrators. With an empty text, no group is
.PARAMETER SiteAuditorGroupId
    The ID of the group whose members are site auditors. With an empty text, no group is
.EXAMPLE
    Update-TfcAdminSCIMSettings -Paused $true
.EXAMPLE
    Update-TfcAdminSCIMSettings -SiteAuditorGroupId (Get-TfcAdminSCIMGroup -Search "auditors").data[0].id
#>
function Update-TfcAdminSCIMSettings {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $false)]
        [bool]$Paused,

        [Parameter(Mandatory = $false)]
        [string]$SiteAdminGroupId,

        [Parameter(Mandatory = $false)]
        [string]$SiteAuditorGroupId
    )

    $attributes = @{}
    if ($PSBoundParameters.ContainsKey('Paused')) { $attributes['paused'] = $Paused }
    if ($PSBoundParameters.ContainsKey('SiteAdminGroupId')) { $attributes['site-admin-group-scim-id'] = if ($SiteAdminGroupId) { $SiteAdminGroupId } }
    if ($PSBoundParameters.ContainsKey('SiteAuditorGroupId')) { $attributes['site-auditor-group-scim-id'] = if ($SiteAuditorGroupId) { $SiteAuditorGroupId } }
    if ($attributes.Count -eq 0) { throw 'At least one setting must be specified for the update' }
    $body = @{ data = @{ type = 'scim-settings'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Change the SCIM settings')) {
        return Invoke-TfcApi -Uri '/admin/scim-settings' -Method PATCH -Body $body
    }
}
