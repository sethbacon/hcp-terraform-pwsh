<#
.SYNOPSIS
    Deletes several team tokens at once
.DESCRIPTION
    Deletes tokens of any teams of an organization. Get-TfcOrganizationTeamToken lists them with their IDs.
.PARAMETER Organization
    The organization name
.PARAMETER TokenIds
    The IDs of the tokens (format: at-xxxxx)
.EXAMPLE
    Remove-TfcOrganizationTeamToken -Organization "my-org" -TokenIds "at-1", "at-2"
.EXAMPLE
    Remove-TfcOrganizationTeamToken -Organization "my-org" -TokenIds (Get-TfcOrganizationTeamToken -Organization "my-org" -Status expired -AllPages).data.id
#>
function Remove-TfcOrganizationTeamToken {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string[]]$TokenIds
    )

    $body = @{
        data = @($TokenIds | ForEach-Object { @{ type = 'authentication-tokens'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Delete $($TokenIds.Count) team tokens")) {
        Invoke-TfcApi -Uri "/organizations/$Organization/team-tokens" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
