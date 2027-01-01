<#
.SYNOPSIS
    Uploads the files of a Stack configuration
.DESCRIPTION
    Uploads a tar.gz file with the files of a Stack to a configuration that New-TfcStackConfiguration created.
    Get-TfcStackConfigurationUploadUrl returns the address. HCP Terraform then starts to plan the deployments.
.PARAMETER UploadUrl
    The address from Get-TfcStackConfigurationUploadUrl
.PARAMETER TarballPath
    The path of the tar.gz file
.EXAMPLE
    $url = (Get-TfcStackConfigurationUploadUrl -StackConfigurationId "stc-123").data.'source-upload-url'
    Invoke-TfcStackConfigurationUpload -UploadUrl $url -TarballPath "./stack.tar.gz"
#>
function Invoke-TfcStackConfigurationUpload {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UploadUrl,

        [Parameter(Mandatory = $true)]
        [string]$TarballPath
    )

    $path = Resolve-Path -Path $TarballPath -ErrorAction Stop

    if ($PSCmdlet.ShouldProcess("$path", "Upload Stack configuration")) {
        Initialize-TfcServer
        $null = Invoke-RestMethod -Verbose:$false -Uri $UploadUrl -Method PUT -Body ([System.IO.File]::ReadAllBytes($path)) -ContentType 'application/octet-stream'
        return $true
    }
}
