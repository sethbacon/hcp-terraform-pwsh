<#
.SYNOPSIS
    Creates the SCIM configuration of an organization
.DESCRIPTION
    Lets the identity provider of an organization add and remove users and teams. The organization needs single sign-on, and it can have
    one SCIM configuration. New-TfcSCIMToken creates the token for the identity provider.
    Only owners of the organization and the token of the owners team may do this.
.PARAMETER Organization
    The organization name
.PARAMETER Disabled
    Create the configuration without accepting requests yet. Enable-TfcSCIMConfiguration turns it on
.EXAMPLE
    New-TfcSCIMConfiguration -Organization "my-org"
.EXAMPLE
    New-TfcSCIMConfiguration -Organization "my-org" -Disabled
#>
function New-TfcSCIMConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$Disabled
    )

    $body = @{
        data = @{ type = 'scim-configurations'; attributes = @{ enabled = -not $Disabled } }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create SCIM configuration")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/scim-configuration" -Method POST -Body $body
    }
}
