<#
.SYNOPSIS
    Lists the users that an identity provider has sent
.DESCRIPTION
    Shows the users that an identity provider such as Entra ID or Okta manages: their IDs there, whether they are active, and when they
    last changed. The users are in Resources. Get-TfcOrganizationMembership shows all members of an organization.
    This needs a SCIM token in TFE_SCIM_TOKEN. Create one only for this, and keep it secret: it can also change users and groups.
.PARAMETER SCIMConfigurationId
    The ID of the SCIM configuration (format: scimconf-xxxxx). HCP Terraform needs it, Terraform Enterprise has none
.PARAMETER UserId
    The ID of one user, which is the id in the answer and not the one that starts with user-
.PARAMETER UserName
    Only the user with this user name in the identity provider, such as an email address
.PARAMETER ExternalId
    Only the user with this ID in the identity provider
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    (Get-TfcSCIMUser -SCIMConfigurationId "scimconf-abc123" -AllPages).Resources | Where-Object active -EQ $false
.EXAMPLE
    (Get-TfcSCIMUser -UserName "jane@example.com").Resources.meta.lastModified
#>
function Get-TfcSCIMUser {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param(
        [Parameter(Mandatory = $false)]
        [string]$SCIMConfigurationId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$UserId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Name')]
        [string]$UserName,

        [Parameter(Mandatory = $true, ParameterSetName = 'ExternalId')]
        [string]$ExternalId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllPages
    )

    $filter = if ($UserName) { "userName eq $(ConvertTo-Json $UserName)" } elseif ($ExternalId) { "externalId eq $(ConvertTo-Json $ExternalId)" }
    $query = ConvertTo-FilterQuery ([ordered]@{ filter = $filter })
    if ($UserId) { return Invoke-TfcSCIMApi -Uri "/Users/$UserId$query" -SCIMConfigurationId $SCIMConfigurationId }
    return Invoke-TfcSCIMApi -Uri "/Users$query" -SCIMConfigurationId $SCIMConfigurationId -AllPages:$AllPages
}
