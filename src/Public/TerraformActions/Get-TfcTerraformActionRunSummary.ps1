<#
.SYNOPSIS
    Lists the runs that invoked a Terraform action
.DESCRIPTION
    Retrieves one entry for each run, with the number of successful and failed invocations.
    Get-TfcTerraformActionInvocation lists the invocations of one run.
.PARAMETER ActionId
    The ID of the action (format: action-xxxxx)
.PARAMETER RunId
    Only return the entry of this run (format: run-xxxxx)
.PARAMETER InvocationMethod
    Only list runs that invoked the action on its own (direct) or with a resource (lifecycle)
.PARAMETER Status
    Only list runs in which the invocations had this result
.PARAMETER InvokedBy
    Only list runs of these users. Get-TfcTerraformActionFilterOption lists the names
.PARAMETER Source
    Only list runs that were started in this way
.PARAMETER InvokedSince
    Only list runs whose last invocation was at this time or later
.PARAMETER InvokedUntil
    Only list runs whose last invocation was at this time or earlier
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcTerraformActionRunSummary -ActionId "action-123"
.EXAMPLE
    Get-TfcTerraformActionRunSummary -ActionId "action-123" -Status not_successful -InvokedSince (Get-Date).AddDays(-7) -AllPages
#>
function Get-TfcTerraformActionRunSummary {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ActionId,

        [Parameter(Mandatory = $false)]
        [string]$RunId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('direct', 'lifecycle')]
        [string[]]$InvocationMethod,

        [Parameter(Mandatory = $false)]
        [ValidateSet('successful', 'not_successful', 'not_invoked', 'run_in_progress')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [string[]]$InvokedBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('tfe-api', 'terraform', 'terraform+cloud', 'tfe-configuration-version', 'tfe-run-trigger', 'tfe-ui')]
        [string[]]$Source,

        [Parameter(Mandatory = $false)]
        [datetime]$InvokedSince,

        [Parameter(Mandatory = $false)]
        [datetime]$InvokedUntil,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $uri = "/terraform-actions/$ActionId/invocations/run-summary" + (ConvertTo-FilterQuery ([ordered]@{
        'filter[run][id]'                     = $RunId
        'filter[invocation_method]'           = $InvocationMethod
        'filter[aggregate_invocation_status]' = $Status
        'filter[invoked_by]'                  = $InvokedBy
        'filter[source]'                      = $Source
        'filter[invoked_at][gte]'             = $InvokedSince
        'filter[invoked_at][lte]'             = $InvokedUntil
    }))

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
