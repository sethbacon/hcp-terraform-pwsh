<#
.SYNOPSIS
    Creates a SCIM token for Terraform Enterprise
.DESCRIPTION
    Creates a token with which an identity provider signs in to the whole server. Only the answer to this request contains the token
    (data.attributes.token). Only for site administrators of Terraform Enterprise.
.PARAMETER Description
    What the token is for
.PARAMETER ExpiresAt
    When the token expires: at least 29 and at most 365 days from now. 365 days is the default
.EXAMPLE
    $token = New-TfcAdminSCIMToken -Description "Entra ID" -ExpiresAt (Get-Date).AddDays(90)
    $token.data.attributes.token
#>
function New-TfcAdminSCIMToken {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [datetime]$ExpiresAt
    )

    $attributes = @{}
    if ($Description) { $attributes['description'] = $Description }
    if ($ExpiresAt) { $attributes['expired-at'] = $ExpiresAt.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ') }
    $body = @{ data = @{ type = 'authentication-tokens'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Create a SCIM token')) {
        return Invoke-TfcApi -Uri '/admin/scim-tokens' -Method POST -Body $body
    }
}
