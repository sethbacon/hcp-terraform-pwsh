<#
.SYNOPSIS
    Lists the run task configurations of a project
.DESCRIPTION
    Retrieves the configurations that attach run tasks to a project.
.PARAMETER Organization
    The name of the organization
.PARAMETER ProjectId
    The ID of the project
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRunTaskConfig -Organization "my-org" -ProjectId "prj-123"
#>
function Get-TfcRunTaskConfig {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/task-configs?filter[target_type]=projects&filter[target_id]=$ProjectId" -AllPages:$AllPages
}
