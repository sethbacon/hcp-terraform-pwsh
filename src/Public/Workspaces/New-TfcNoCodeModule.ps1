<#
.SYNOPSIS
    Create a no-code module
.DESCRIPTION
    Creates a no-code module for self-service infrastructure provisioning
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER RegistryModuleId
    The ID of the registry module to use
.PARAMETER Name
    The name of the no-code module
.PARAMETER Enabled
    Whether the module is enabled for use
.PARAMETER VersionPin
    The version of the module to use. Without it, new workspaces get the latest one
.PARAMETER VariableOptions
    The values that people can choose from, for each variable, such as @{ region = "us-east-1", "eu-west-1"; size = 1, 3 }
.EXAMPLE
    New-TfcNoCodeModule -OrganizationName my-org -RegistryModuleId rm-abc123 -Name "S3 Bucket" -Enabled $true
#>
function New-TfcNoCodeModule {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $true)]
        [string]$RegistryModuleId,
        [Parameter(Mandatory = $true)]
        [string]$Name,
        [Parameter(Mandatory = $false)]
        [bool]$Enabled = $true,

        [Parameter(Mandatory = $false)]
        [string]$VersionPin,

        [Parameter(Mandatory = $false)]
        [hashtable]$VariableOptions
    )

    Initialize-TfcConnection

    $attributes = @{ enabled = $Enabled }
    if ($VersionPin) { $attributes['version-pin'] = $VersionPin }

    $relationships = @{ 'registry-module' = @{ data = @{ type = 'registry-modules'; id = $RegistryModuleId } } }
    if ($VariableOptions) {
        $options = foreach ($variable in $VariableOptions.Keys | Sort-Object) {
            $values = @($VariableOptions[$variable])
            $type = if ($values[0] -is [bool]) { 'bool' } elseif ($values[0] -is [ValueType]) { 'number' } else { 'string' }
            @{ type = 'variable-options'; attributes = @{ 'variable-name' = $variable; 'variable-type' = $type; options = $values } }
        }
        $relationships['variable-options'] = @{ data = @($options) }
    }

    $body = @{
        data = @{
            type = "no-code-modules"
            attributes = $attributes
            relationships = $relationships
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $OrganizationName", "Create no-code module: $Name")) {
        Write-Verbose "Creating no-code module: $Name"
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/no-code-modules" -Method POST -Body $body
    }
}
