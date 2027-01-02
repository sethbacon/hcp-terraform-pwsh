<#
.SYNOPSIS
    Shows whether a node of Terraform Enterprise can be stopped
.DESCRIPTION
    Shows for each node whether it still works on something. is_safe_to_terminate is $true once a node that was told to finish
    has no work left. This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.PARAMETER Node
    Only the nodes with these names
.PARAMETER Local
    Only the node that gets the request. Set TFE_SYSTEM_ADDRESS to the address of that node, not of a load balancer
.EXAMPLE
    (Get-TfcSystemDrainStatus).data.attributes | Select-Object hostname, status, is_safe_to_terminate
.EXAMPLE
    (Get-TfcSystemDrainStatus -Local).is_safe_to_terminate
#>
function Get-TfcSystemDrainStatus {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string[]]$Node,

        [Parameter(Mandatory = $false)]
        [switch]$Local
    )

    if ($Local) {
        if ($Node) { throw 'Use -Local without -Node' }
        return Invoke-TfcSystemApi -Uri '/nodes/self/drain-status'
    }
    $query = @($Node | Where-Object { $_ } | ForEach-Object { "filter[nodes]=$([uri]::EscapeDataString($_))" }) -join '&'
    return Invoke-TfcSystemApi -Uri "/nodes/drain-status$(if ($query) { "?$query" })"
}
