<#
.SYNOPSIS
    Gets reserved tag keys
.DESCRIPTION
    Lists the tag keys that an organization has reserved, so that its projects and workspaces use the same keys
.PARAMETER Organization
    The name of the organization
.EXAMPLE
    Get-TfcReservedTagKey -Organization "my-org"
.OUTPUTS
    Array of PSCustomObjects representing reserved tag keys
#>
function Get-TfcReservedTagKey {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    Write-Verbose "Retrieving reserved tag keys for organization: $Organization"

    $result = Invoke-TfcApi -Uri "/organizations/$Organization/reserved-tag-keys"

    return $result.data
}
