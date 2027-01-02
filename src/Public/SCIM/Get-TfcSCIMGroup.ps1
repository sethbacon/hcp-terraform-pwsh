<#
.SYNOPSIS
    Lists the groups that an identity provider has sent
.DESCRIPTION
    Shows the groups that an identity provider such as Entra ID or Okta manages, with their members. The groups are in Resources.
    This needs a SCIM token in TFE_SCIM_TOKEN. Create one only for this, and keep it secret: it can also change users and groups.
.PARAMETER SCIMConfigurationId
    The ID of the SCIM configuration (format: scimconf-xxxxx). HCP Terraform needs it, Terraform Enterprise has none
.PARAMETER GroupId
    The ID of one group, which is the id in the answer
.PARAMETER Name
    Only the group with this name
.PARAMETER ExternalId
    Only the group with this ID in the identity provider
.PARAMETER WithoutMembers
    Leave out the members, which is faster for large groups
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    (Get-TfcSCIMGroup -SCIMConfigurationId "scimconf-abc123" -Name "Platform").Resources.members.display
.EXAMPLE
    (Get-TfcSCIMGroup -WithoutMembers -AllPages).Resources.displayName
#>
function Get-TfcSCIMGroup {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param(
        [Parameter(Mandatory = $false)]
        [string]$SCIMConfigurationId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$GroupId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Name')]
        [string]$Name,

        [Parameter(Mandatory = $true, ParameterSetName = 'ExternalId')]
        [string]$ExternalId,

        [Parameter(Mandatory = $false)]
        [switch]$WithoutMembers,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllPages
    )

    $filter = if ($Name) { "displayName eq $(ConvertTo-Json $Name)" } elseif ($ExternalId) { "externalId eq $(ConvertTo-Json $ExternalId)" }
    $query = ConvertTo-FilterQuery ([ordered]@{ filter = $filter; excludedAttributes = if ($WithoutMembers) { 'members' } })
    if ($GroupId) { return Invoke-TfcSCIMApi -Uri "/Groups/$GroupId$query" -SCIMConfigurationId $SCIMConfigurationId }
    return Invoke-TfcSCIMApi -Uri "/Groups$query" -SCIMConfigurationId $SCIMConfigurationId -AllPages:$AllPages
}
