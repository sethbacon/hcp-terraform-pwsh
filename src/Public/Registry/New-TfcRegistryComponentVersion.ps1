<#
.SYNOPSIS
    Creates a version of a Stack component configuration
.DESCRIPTION
    Creates a version of a component configuration that has no repository. The answer contains the address for its files,
    which Invoke-TfcRegistryComponentVersionUpload uploads.
.PARAMETER ComponentId
    The ID of the component configuration (format: comp-xxxxx)
.PARAMETER Version
    The version of the component configuration
.EXAMPLE
    $version = New-TfcRegistryComponentVersion -ComponentId "comp-123" -Version "1.0.0"
    Invoke-TfcRegistryComponentVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./component.tar.gz"
#>
function New-TfcRegistryComponentVersion {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComponentId,

        [Parameter(Mandatory = $true)]
        [string]$Version
    )

    $body = @{ data = @{ type = 'registry-component-versions'; attributes = @{ version = $Version } } } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Component configuration: $ComponentId", "Create version: $Version")) {
        return Invoke-TfcApi -Uri "/registry-components/$ComponentId/versions" -Method POST -Body $body
    }
}
