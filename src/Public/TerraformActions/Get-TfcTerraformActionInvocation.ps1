<#
.SYNOPSIS
    Lists the invocations of a Terraform action in a run
.DESCRIPTION
    Retrieves the invocations in the order in which they ran, with their result and the resource that triggered them.
.PARAMETER ActionId
    The ID of the action (format: action-xxxxx)
.PARAMETER RunId
    The ID of the run (format: run-xxxxx)
.PARAMETER Status
    Only list invocations with this result
.PARAMETER Query
    Only list invocations with this text in their key, status, event or resource address
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcTerraformActionInvocation -ActionId "action-123" -RunId "run-123"
.EXAMPLE
    Get-TfcTerraformActionInvocation -ActionId "action-123" -RunId "run-123" -Status failed, not_invoked
#>
function Get-TfcTerraformActionInvocation {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ActionId,

        [Parameter(Mandatory = $true)]
        [string]$RunId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('successful', 'failed', 'not_invoked')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $uri = "/terraform-actions/$ActionId/runs/$RunId/invocations" + (ConvertTo-FilterQuery ([ordered]@{
        'filter[status]' = $Status
        'q'              = $Query
    }))

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
