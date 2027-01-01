<#
.SYNOPSIS
    Creates a new organization tag
.DESCRIPTION
    Creates a new tag in an organization for categorizing workspaces
.PARAMETER OrganizationName
    The organization name
.PARAMETER Name
    The name for the new tag
.EXAMPLE
    New-TfcOrganizationTag -OrganizationName "my-org" -Name "production"
#>
function New-TfcOrganizationTag {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $true)]
        [string]$Name
    )

    Initialize-TfcConnection

    $body = @{
        data = @{
            type = "tags"
            attributes = @{
                name = $Name
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization '$OrganizationName'", "Create tag '$Name'")) {
        Write-Verbose "Creating tag '$Name' in organization: $OrganizationName"
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/tags" -Method POST -Body $body
    }
}
