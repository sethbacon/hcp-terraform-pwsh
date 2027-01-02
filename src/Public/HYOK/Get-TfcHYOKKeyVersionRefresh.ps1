<#
.SYNOPSIS
    Refreshes HYOK key versions
.DESCRIPTION
    Queries for newly available key versions for a HYOK configuration
.PARAMETER ConfigurationId
    The HYOK configuration ID
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcHYOKKeyVersionRefresh -ConfigurationId "hyok-abc123"
.OUTPUTS
    PSCustomObject representing refreshed key version data
#>
function Get-TfcHYOKKeyVersionRefresh {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ConfigurationId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Refreshing HYOK key versions for configuration: $ConfigurationId"
    return Invoke-TfcApi -Uri "/hyok-configurations/$ConfigurationId/hyok-customer-key-versions?refresh=true" -AllPages:$AllPages
}
