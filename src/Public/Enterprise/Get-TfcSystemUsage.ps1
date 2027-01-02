<#
.SYNOPSIS
    Shows how much Terraform Enterprise is used
.DESCRIPTION
    Gets the usage report for HashiCorp, such as the number of workspaces, for servers that cannot send it themselves.
    This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.EXAMPLE
    Get-TfcSystemUsage | ConvertTo-Json -Depth 20 | Set-Content usage.json
#>
function Get-TfcSystemUsage {
    [CmdletBinding()]
    param()

    return Invoke-TfcSystemApi -Uri '/usage/bundle'
}
