<#
.SYNOPSIS
    Lists the repositories of a VCS connection
.DESCRIPTION
    Retrieves the repositories that an OAuth token can read. When there are more pages, meta.next-page of the answer has the number of the next one.
.PARAMETER OAuthTokenId
    The ID of the OAuth token (format: ot-xxxxx). Get-TfcOAuthToken lists them
.PARAMETER VcsOrganization
    The name of the organization at the VCS provider. Azure DevOps needs it, and Get-TfcOAuthTokenVcsOrganization lists them
.PARAMETER PageNumber
    The page number to retrieve
.PARAMETER PageSize
    The number of results per page
.EXAMPLE
    Get-TfcOAuthTokenRepository -OAuthTokenId "ot-123"
.EXAMPLE
    Get-TfcOAuthTokenRepository -OAuthTokenId "ot-123" -VcsOrganization "my-devops-org" -PageNumber 2
#>
function Get-TfcOAuthTokenRepository {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OAuthTokenId,

        [Parameter(Mandatory = $false)]
        [string]$VcsOrganization,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber = 1,

        [Parameter(Mandatory = $false)]
        [int]$PageSize = 20
    )

    $query = ConvertTo-FilterQuery ([ordered]@{ organization = $VcsOrganization; 'page[number]' = $PageNumber; 'page[size]' = $PageSize })
    return Invoke-TfcApi -Uri "/oauth-tokens/$OAuthTokenId/authorized-repos$query"
}
