<#
.SYNOPSIS
    Creates a SCIM token
.DESCRIPTION
    Creates a token with which the identity provider signs in to HCP Terraform.
    Only the answer to this request contains the token (data.attributes.token). Only owners of the organization and the token of the owners team may do this.
.PARAMETER SCIMConfigurationId
    The ID of the SCIM configuration (format: scimconf-xxxxx)
.PARAMETER Description
    A description of the token
.PARAMETER ExpiresAt
    When the token expires: at least 30 days and at most one year from now. One year is the default
.EXAMPLE
    $token = New-TfcSCIMToken -SCIMConfigurationId "scimconf-123" -Description "Entra ID" -ExpiresAt (Get-Date).AddDays(90)
    $token.data.attributes.token
#>
function New-TfcSCIMToken {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$SCIMConfigurationId,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [datetime]$ExpiresAt
    )

    $attributes = @{}
    if ($Description) { $attributes['description'] = $Description }
    if ($ExpiresAt) { $attributes['expired-at'] = $ExpiresAt.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ') }
    $body = @{ data = @{ type = 'authentication-tokens'; attributes = $attributes } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("SCIM configuration: $SCIMConfigurationId", "Create token")) {
        return Invoke-TfcApi -Uri "/scim-configurations/$SCIMConfigurationId/authentication-tokens" -Method POST -Body $body
    }
}
