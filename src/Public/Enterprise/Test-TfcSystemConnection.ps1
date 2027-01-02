<#
.SYNOPSIS
    Checks the connection to the system API of Terraform Enterprise
.DESCRIPTION
    Returns $true if the system API answers and accepts the token. Otherwise the error says why.
    This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.EXAMPLE
    Test-TfcSystemConnection
#>
function Test-TfcSystemConnection {
    [OutputType([bool])]
    [CmdletBinding()]
    param()

    $null = Invoke-TfcSystemApi -Uri '/ping'
    return $true
}
