<#
.SYNOPSIS
    Gets state versions for a workspace
.DESCRIPTION
    Retrieves state versions from a Terraform Cloud workspace
.PARAMETER WorkspaceId
    The workspace ID
.PARAMETER StateVersionId
    Optional state version ID to get a specific version
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER PageSize
    Number of items per page (1-100, default 20)
.PARAMETER PageNumber
    Page number to retrieve (default 1)
.PARAMETER Status
    Only list state versions with this status
.EXAMPLE
    Get-TfcStateVersion -WorkspaceId "ws-123"
.EXAMPLE
    Get-TfcStateVersion -StateVersionId "sv-abc123"
.OUTPUTS
    PSCustomObject representing state versions
#>
function Get-TfcStateVersion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [string]$StateVersionId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 100)]
        [int]$PageSize = 20,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber = 1,

        [Parameter(Mandatory = $false)]
        [ValidateSet('pending', 'finalized', 'discarded')]
        [string]$Status
    )

    if ($StateVersionId) {
        if ($Status) { throw "Status only works in a list, without StateVersionId" }
        Write-Verbose "Getting state version: $StateVersionId"
        return Invoke-TfcApi -Uri "/state-versions/$StateVersionId"
    }
    elseif ($WorkspaceId) {
        if (-not (Test-WorkspaceIdFormat -WorkspaceId $WorkspaceId)) {
            throw "Invalid workspace ID format. Expected format: ws-xxxxxxxxxx"
        }

        # The API lists state versions by the names of the workspace and its organization.
        $workspace = (Invoke-TfcApi -Uri "/workspaces/$WorkspaceId").data
        $uri = "/state-versions?filter%5Bworkspace%5D%5Bname%5D=$([uri]::EscapeDataString($workspace.attributes.name))" +
            "&filter%5Borganization%5D%5Bname%5D=$([uri]::EscapeDataString($workspace.relationships.organization.data.id))" +
            "&page%5Bsize%5D=$PageSize&page%5Bnumber%5D=$PageNumber" +
            (ConvertTo-FilterQuery -Append @{ 'filter[status]' = $Status })
        Write-Verbose "Getting state versions for workspace: $WorkspaceId"
        return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
    }
    else {
        throw "Either WorkspaceId or StateVersionId must be provided"
    }
}
