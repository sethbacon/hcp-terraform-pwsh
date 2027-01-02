<#
.SYNOPSIS
    Shows whether Terraform Enterprise is ready
.DESCRIPTION
    Checks the storage, the database and the other parts that Terraform Enterprise needs. A server that is not ready is not an error:
    its status is ERROR or DRAINING then. Without -AllNodes it is the node that gets the request, and no token is needed.
.PARAMETER AllNodes
    Check all nodes. This uses the system API, which needs TFE_SYSTEM_TOKEN
.PARAMETER TimeoutSeconds
    How long the check may take, 1 to 30 seconds
.EXAMPLE
    (Get-TfcSystemReadiness).status
.EXAMPLE
    Get-TfcSystemReadiness -AllNodes | Where-Object status -NE "OK"
#>
function Get-TfcSystemReadiness {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [switch]$AllNodes,

        [Parameter(Mandatory = $false)]
        [int]$TimeoutSeconds
    )

    $query = if ($TimeoutSeconds) { "?timeout=$TimeoutSeconds" }
    if ($AllNodes) { return Invoke-TfcSystemApi -Uri "/nodes/readiness$query" }
    return Invoke-TfcSystemApi -Uri "/health/readiness$query" -WithoutToken
}
