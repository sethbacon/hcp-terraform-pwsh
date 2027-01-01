<#
.SYNOPSIS
    Uploads the files of a version of a Stack component configuration
.DESCRIPTION
    Uploads a tar.gz file with the files of a component configuration to a version that New-TfcRegistryComponentVersion created.
.PARAMETER UploadUrl
    The upload link from the answer of New-TfcRegistryComponentVersion
.PARAMETER TarballPath
    The path of the tar.gz file
.EXAMPLE
    $version = New-TfcRegistryComponentVersion -ComponentId "comp-123" -Version "1.0.0"
    Invoke-TfcRegistryComponentVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./component.tar.gz"
#>
function Invoke-TfcRegistryComponentVersionUpload {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UploadUrl,

        [Parameter(Mandatory = $true)]
        [string]$TarballPath
    )

    $path = Resolve-Path -Path $TarballPath -ErrorAction Stop

    if ($PSCmdlet.ShouldProcess("$path", "Upload component configuration version")) {
        Initialize-TfcServer
        $null = Invoke-RestMethod -Verbose:$false -Uri $UploadUrl -Method PUT -Body ([System.IO.File]::ReadAllBytes($path)) -ContentType 'application/octet-stream'
        return $true
    }
}
