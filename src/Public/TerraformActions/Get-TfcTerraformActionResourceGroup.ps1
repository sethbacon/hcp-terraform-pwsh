<#
.SYNOPSIS
    Lists the resources that triggered a Terraform action in a run
.DESCRIPTION
    Retrieves one entry for each resource, with the invocations that it triggered. Invocations of an action on its own are not part of it.
.PARAMETER ActionId
    The ID of the action (format: action-xxxxx)
.PARAMETER RunId
    The ID of the run (format: run-xxxxx)
.PARAMETER Status
    Only list resources whose invocations had this result
.PARAMETER Query
    Only list resources with this text in their address, or in the key, status or event of an invocation
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcTerraformActionResourceGroup -ActionId "action-123" -RunId "run-123"
#>
function Get-TfcTerraformActionResourceGroup {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ActionId,

        [Parameter(Mandatory = $true)]
        [string]$RunId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('successful', 'not_successful', 'not_invoked')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $uri = "/terraform-actions/$ActionId/runs/$RunId/invocations/lifecycle-resource-groups" + (ConvertTo-FilterQuery ([ordered]@{
        'filter[aggregate_status]' = $Status
        'q'                        = $Query
    }))

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
