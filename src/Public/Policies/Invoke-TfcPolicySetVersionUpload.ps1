<#
.SYNOPSIS
    Uploads the files of a policy set version
.DESCRIPTION
    Uploads a tar.gz file with the policies and their configuration. New-TfcPolicySetVersion returns the address, which is valid
    for one hour.
.PARAMETER UploadUrl
    The address from the policy set version (data.links.upload)
.PARAMETER TarballPath
    The path of the tar.gz file
.EXAMPLE
    $version = New-TfcPolicySetVersion -PolicySetId "polset-123"
    Invoke-TfcPolicySetVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./policies.tar.gz"
#>
function Invoke-TfcPolicySetVersionUpload {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UploadUrl,

        [Parameter(Mandatory = $true)]
        [string]$TarballPath
    )

    $path = Resolve-Path -Path $TarballPath -ErrorAction Stop

    if ($PSCmdlet.ShouldProcess("$path", "Upload policy set version")) {
        Initialize-TfcServer
        $null = Invoke-RestMethod -Verbose:$false -Uri $UploadUrl -Method PUT -Body ([System.IO.File]::ReadAllBytes($path)) -ContentType 'application/octet-stream'
        return $true
    }
}
