<#
.SYNOPSIS
    Takes an OAuth client away from projects
.DESCRIPTION
    Removes projects from an OAuth client. The client and the projects themselves stay.
.PARAMETER OAuthClientId
    The ID of the OAuth client (format: oc-xxxxx)
.PARAMETER ProjectIds
    The IDs of the projects (format: prj-xxxxx)
.EXAMPLE
    Remove-TfcOAuthClientProject -OAuthClientId "oc-123" -ProjectIds "prj-123"
#>
function Remove-TfcOAuthClientProject {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OAuthClientId,

        [Parameter(Mandatory = $true)]
        [string[]]$ProjectIds
    )

    $body = @{
        data = @($ProjectIds | ForEach-Object { @{ type = 'projects'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("OAuth client: $OAuthClientId", "Remove projects: $($ProjectIds -join ', ')")) {
        Invoke-TfcApi -Uri "/oauth-clients/$OAuthClientId/relationships/projects" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
