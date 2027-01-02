<#
.SYNOPSIS
    Uploads the checksums of a registry provider version
.DESCRIPTION
    Uploads the file with the checksums of a provider version, or its signature. New-TfcRegistryProviderVersion returns an address
    for each. Invoke-TfcRegistryProviderPlatformUpload uploads the provider itself.
.PARAMETER UploadUrl
    The upload URL from the provider version (data.links.shasums-upload or data.links.shasums-sig-upload)
.PARAMETER FilePath
    Path to the file to upload (SHA256SUMS or SHA256SUMS.sig)
.EXAMPLE
    $version = New-TfcRegistryProviderVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-org" -Name "custom" -Version "1.0.0" -KeyId "abc123" -Protocols @("5.0")
    Invoke-TfcRegistryProviderVersionUpload -UploadUrl $version.data.links.'shasums-upload' -FilePath "./SHA256SUMS"
.OUTPUTS
    Boolean indicating success
#>
function Invoke-TfcRegistryProviderVersionUpload {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UploadUrl,

        [Parameter(Mandatory = $true)]
        [ValidateScript({Test-Path $_})]
        [string]$FilePath
    )

    $filePath = Resolve-Path $FilePath
    if ($PSCmdlet.ShouldProcess("$filePath", "Upload provider version file")) {
        Write-Verbose "Uploading provider version file from: $filePath"

        try {
            $fileBytes = [System.IO.File]::ReadAllBytes($filePath)
            Initialize-TfcServer
            $null = Invoke-RestMethod -Verbose:$false -Uri $UploadUrl -Method PUT -Body $fileBytes -ContentType "application/octet-stream"
            Write-Verbose "Provider version file uploaded successfully"
            return $true
        }
        catch {
            Write-Error "Failed to upload provider version file: $_"
            return $false
        }
    }
}
