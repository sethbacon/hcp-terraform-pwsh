<#
.SYNOPSIS
    Gets audit trail events
.DESCRIPTION
    Retrieves the audit trail events of the organization that the token belongs to.
    HCP Terraform only accepts an organization token or an audit trail token here, not a user or team token.
.PARAMETER Since
    Optional start date: only events after this time are returned
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAuditTrail -Since (Get-Date).AddDays(-1) -AllPages
.OUTPUTS
    PSCustomObject representing audit trail events
#>
function Get-TfcAuditTrail {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [datetime]$Since,

        [switch]$AllPages
    )

    $uri = '/organization/audit-trail?page%5Bnumber%5D='
    $filter = ''
    if ($PSBoundParameters.ContainsKey('Since')) {
        $utc = $Since.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ss.fffZ', [cultureinfo]::InvariantCulture)
        $filter = "&since=$([uri]::EscapeDataString($utc))"
    }

    Write-Verbose "Getting audit trail events"
    $response = Invoke-TfcApi -Uri "${uri}1$filter"
    if (-not $AllPages) {
        return $response
    }

    # Audit trails number their pages and have no links.next, which Invoke-TfcApi -AllPages follows.
    $events = @($response.data)
    while ($response.pagination.next_page) {
        $response = Invoke-TfcApi -Uri "$uri$($response.pagination.next_page)$filter"
        $events += $response.data
    }
    return [PSCustomObject]@{
        data = $events
        pagination = $response.pagination
    }
}
