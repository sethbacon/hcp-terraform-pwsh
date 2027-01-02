<#
.SYNOPSIS
    Sets how long tokens may last
.DESCRIPTION
    Sets the longest lifetime that an organization allows for one or more types of token. The rules of the other types stay as they are.
    A rule can be changed, but the API cannot remove it again.
.PARAMETER Organization
    The organization name
.PARAMETER TokenType
    The types of token: organization, team, user, audit_trails or metrics
.PARAMETER MaxTtl
    The longest lifetime, for example (New-TimeSpan -Days 90)
.EXAMPLE
    Set-TfcTokenTtlPolicy -Organization "my-org" -TokenType team, user -MaxTtl (New-TimeSpan -Days 90)
#>
function Set-TfcTokenTtlPolicy {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [ValidateSet('organization', 'team', 'user', 'audit_trails', 'metrics')]
        [string[]]$TokenType,

        [Parameter(Mandatory = $true)]
        [ValidateScript({ $_.TotalMilliseconds -ge 1 }, ErrorMessage = 'Give the time as in (New-TimeSpan -Days 90). {0} is less than a millisecond.')]
        [timespan]$MaxTtl
    )

    $body = @{
        data = @{
            type       = 'organization-token-ttl-policies'
            attributes = @{
                'token-ttl-policies' = @($TokenType | ForEach-Object { @{ 'token-type' = $_; 'max-ttl-ms' = [long]$MaxTtl.TotalMilliseconds } })
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Let $($TokenType -join ', ') tokens last at most $MaxTtl")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/token-ttl-policies" -Method PATCH -Body $body
    }
}
