<#
.SYNOPSIS
    Lists the nodes of Terraform Enterprise
.DESCRIPTION
    Shows the IDs of the servers that Terraform Enterprise runs on. Other functions take them as -Node.
    This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.EXAMPLE
    (Get-TfcSystemNode).data
#>
function Get-TfcSystemNode {
    [CmdletBinding()]
    param()

    return Invoke-TfcSystemApi -Uri '/nodes'
}
