<#
.SYNOPSIS
    Makes an OAuth client available to projects
.DESCRIPTION
    Adds projects to an OAuth client that is not available to the whole organization. The other projects stay.
    Update-TfcOAuthClient -OrganizationScoped $false limits a client to its projects.
.PARAMETER OAuthClientId
    The ID of the OAuth client (format: oc-xxxxx)
.PARAMETER ProjectIds
    The IDs of the projects (format: prj-xxxxx)
.EXAMPLE
    Add-TfcOAuthClientProject -OAuthClientId "oc-123" -ProjectIds "prj-123", "prj-456"
#>
function Add-TfcOAuthClientProject {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OAuthClientId,

        [Parameter(Mandatory = $true)]
        [string[]]$ProjectIds
    )

    $body = @{
        data = @($ProjectIds | ForEach-Object { @{ type = 'projects'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("OAuth client: $OAuthClientId", "Add projects: $($ProjectIds -join ', ')")) {
        Invoke-TfcApi -Uri "/oauth-clients/$OAuthClientId/relationships/projects" -Method POST -Body $body | Out-Null
        return $true
    }
}
