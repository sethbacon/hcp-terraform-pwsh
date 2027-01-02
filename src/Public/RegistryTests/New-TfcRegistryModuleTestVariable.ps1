<#
.SYNOPSIS
    Creates a test variable for a registry module
.DESCRIPTION
    Creates a new environment variable for testing a private registry module. To set a Terraform variable of the module, put
    TF_VAR_ in front of its name
.PARAMETER Organization
    The organization name
.PARAMETER ModuleName
    The module name
.PARAMETER ProviderName
    The provider name
.PARAMETER Key
    The name of the environment variable, such as AWS_REGION, or TF_VAR_region for the Terraform variable "region"
.PARAMETER Value
    The variable value
.PARAMETER Category
    The variable category. Only "env" is possible, which is also the default
.PARAMETER HCL
    Whether the value is HCL
.PARAMETER Sensitive
    Whether the variable is sensitive
.PARAMETER Description
    What the variable is for
.EXAMPLE
    New-TfcRegistryModuleTestVariable -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -Key "TF_VAR_region" -Value "us-east-1"
.OUTPUTS
    PSCustomObject representing the created variable
#>
function New-TfcRegistryModuleTestVariable {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$ModuleName,

        [Parameter(Mandatory = $true)]
        [string]$ProviderName,

        [Parameter(Mandatory = $true)]
        [string]$Key,

        [Parameter(Mandatory = $false)]
        [string]$Value = "",

        [Parameter(Mandatory = $false)]
        [ValidateSet("env")]
        [string]$Category = "env",

        [Parameter(Mandatory = $false)]
        [bool]$HCL = $false,

        [Parameter(Mandatory = $false)]
        [bool]$Sensitive = $false,

        [Parameter(Mandatory = $false)]
        [string]$Description
    )

    $uri = "/organizations/$Organization/tests/registry-modules/private/$Organization/$ModuleName/$ProviderName/vars"

    $attributes = @{
        key       = $Key
        value     = $Value
        category  = $Category
        hcl       = $HCL
        sensitive = $Sensitive
    }
    if ($Description) { $attributes['description'] = $Description }

    $body = @{
        data = @{
            type       = "vars"
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 5

    Write-Verbose "Creating test variable '$Key' for module: $Organization/$ModuleName/$ProviderName"
    if ($PSCmdlet.ShouldProcess("Variable '$Key' for module '$Organization/$ModuleName/$ProviderName'", "Create test variable")) {
        return Invoke-TfcApi -Uri $uri -Method POST -Body $body
    }
}
