<#
.SYNOPSIS
    Lists the SCIM tokens of an organization
.DESCRIPTION
    Retrieves the tokens with which the identity provider signs in, without the tokens themselves. Remove-TfcUserToken deletes one by its ID.
    Only owners of the organization and the token of the owners team may do this.
.PARAMETER SCIMConfigurationId
    The ID of the SCIM configuration (format: scimconf-xxxxx)
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcSCIMToken -SCIMConfigurationId (Get-TfcSCIMConfiguration -Organization "my-org").data.id
#>
function Get-TfcSCIMToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$SCIMConfigurationId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/scim-configurations/$SCIMConfigurationId/authentication-tokens" -AllPages:$AllPages
}
