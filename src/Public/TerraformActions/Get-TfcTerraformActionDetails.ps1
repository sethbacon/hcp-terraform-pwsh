<#
.SYNOPSIS
    Gets a Terraform action by ID
.DESCRIPTION
    Retrieves a Terraform action, with the number of its invocations.
.PARAMETER ActionId
    The ID of the action (format: action-xxxxx)
.EXAMPLE
    Get-TfcTerraformActionDetails -ActionId "action-123"
#>
function Get-TfcTerraformActionDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ActionId
    )

    return Invoke-TfcApi -Uri "/terraform-actions/$ActionId"
}
