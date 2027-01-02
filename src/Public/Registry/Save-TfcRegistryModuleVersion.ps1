<#
.SYNOPSIS
    Downloads a module version
.DESCRIPTION
    Saves the files of a private module version as a .tar.gz archive
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The name of the module
.PARAMETER Provider
    The provider of the module, for example aws
.PARAMETER Version
    The version, for example 1.2.0
.PARAMETER OutputPath
    The file to write
.EXAMPLE
    Save-TfcRegistryModuleVersion -Organization "my-org" -Name "vpc" -Provider "aws" -Version "1.2.0" -OutputPath "./vpc.tar.gz"
#>
function Save-TfcRegistryModuleVersion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Provider,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [string]$OutputPath
    )

    Initialize-TfcConnection
    $baseUrl = $script:TfcApiBaseUri -replace '/api/v2$'
    $uri = "$baseUrl/api/registry/v1/modules/$Organization/$Name/$Provider/$Version/download"

    # The address of the archive is in a header. It is signed, so the token is not sent there.
    $answer = Invoke-WebRequest -Uri $uri -Authentication Bearer -Token $script:TfcToken -ErrorAction Stop
    $archive = [uri]::new([uri]$uri, "$($answer.Headers['X-Terraform-Get'])")
    Invoke-WebRequest -Uri $archive -OutFile $OutputPath -ErrorAction Stop
    return Get-Item -Path $OutputPath
}
