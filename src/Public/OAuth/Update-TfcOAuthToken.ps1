<#
.SYNOPSIS
    Update an OAuth token
.DESCRIPTION
    Updates an OAuth token's SSH key
.PARAMETER OAuthTokenId
    The ID of the OAuth token (format: ot-xxxxx)
.PARAMETER SSHKey
    The private SSH key that HCP Terraform uses to clone Git submodules
.EXAMPLE
    Update-TfcOAuthToken -OAuthTokenId ot-abc123 -SSHKey (Get-Content ./id_ed25519 -Raw)
#>
function Update-TfcOAuthToken {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OAuthTokenId,
        [Parameter(Mandatory = $true)]
        [string]$SSHKey
    )

    Initialize-TfcConnection

    $body = @{
        data = @{
            type = "oauth-tokens"
            attributes = @{
                "ssh-key" = $SSHKey
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("OAuth Token: $OAuthTokenId", "Update")) {
        Write-Verbose "Updating OAuth token: $OAuthTokenId"
        return Invoke-TfcApi -Uri "/oauth-tokens/$OAuthTokenId" -Method PATCH -Body $body
    }
}
