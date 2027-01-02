<#
.SYNOPSIS
    Checks the parts of Terraform Enterprise in detail
.DESCRIPTION
    Runs the checks for the parts of Terraform Enterprise, such as the database and the storage, and shows warnings and errors.
    This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.PARAMETER Check
    Only these groups of checks or single checks, such as redis or database.valid_config
.PARAMETER Node
    Only these nodes
.PARAMETER TimeoutSeconds
    How long all checks together may take, 1 to 300 seconds
.EXAMPLE
    (Get-TfcSystemDiagnostics).checks | Where-Object status -NE "OK"
.EXAMPLE
    Get-TfcSystemDiagnostics -Check redis, database -TimeoutSeconds 60
#>
function Get-TfcSystemDiagnostics {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string[]]$Check,

        [Parameter(Mandatory = $false)]
        [string[]]$Node,

        [Parameter(Mandatory = $false)]
        [int]$TimeoutSeconds
    )

    $query = @(
        if ($TimeoutSeconds) { "timeout=$TimeoutSeconds" }
        if ($Check) { "check=$([uri]::EscapeDataString($Check -join ','))" }
        foreach ($item in $Node) { "nodes=$([uri]::EscapeDataString($item))" }
    ) -join '&'
    return Invoke-TfcSystemApi -Uri "/diagnostics$(if ($query) { "?$query" })"
}
