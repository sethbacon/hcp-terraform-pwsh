<#
.SYNOPSIS
    Creates a new test run for a registry module
.DESCRIPTION
    Initiates a new test run for a private registry module
.PARAMETER Organization
    The organization name
.PARAMETER ModuleName
    The module name
.PARAMETER ProviderName
    The provider name
.PARAMETER ConfigurationVersionId
    Optional configuration version ID to use for the test
.PARAMETER Filters
    The test files to run, such as "tests/network.tftest.hcl". Without it, all of them run
.PARAMETER TestDirectory
    The folder with the tests (default: tests)
.PARAMETER Variables
    Values for input variables of the tests, such as @{ region = "us-east-1"; size = 3 }
.PARAMETER Detailed
    Shows the plan or the state of each run block
.EXAMPLE
    New-TfcRegistryModuleTestRun -Organization "my-org" -ModuleName "vpc" -ProviderName "aws"
.OUTPUTS
    PSCustomObject representing the created test run
#>
function New-TfcRegistryModuleTestRun {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$ModuleName,

        [Parameter(Mandatory = $true)]
        [string]$ProviderName,

        [Parameter(Mandatory = $false)]
        [string]$ConfigurationVersionId,

        [Parameter(Mandatory = $false)]
        [string[]]$Filters,

        [Parameter(Mandatory = $false)]
        [string]$TestDirectory,

        [Parameter(Mandatory = $false)]
        [hashtable]$Variables,

        [Parameter(Mandatory = $false)]
        [switch]$Detailed
    )

    $uri = "/organizations/$Organization/tests/registry-modules/private/$Organization/$ModuleName/$ProviderName/test-runs"

    $body = @{
        data = @{
            type = "test-runs"
        }
    }

    $attributes = @{}
    if ($Filters) { $attributes['filters'] = $Filters }
    if ($TestDirectory) { $attributes['test-directory'] = $TestDirectory }
    if ($Detailed) { $attributes['verbose'] = $true }
    if ($Variables) {
        $attributes['variables'] = @(
            foreach ($name in $Variables.Keys | Sort-Object) { @{ key = $name; value = ConvertTo-HclValue $Variables[$name] } }
        )
    }
    if ($attributes.Count -gt 0) { $body.data.attributes = $attributes }

    if ($ConfigurationVersionId) {
        $body.data.relationships = @{
            'configuration-version' = @{
                data = @{
                    type = "configuration-versions"
                    id   = $ConfigurationVersionId
                }
            }
        }
    }

    $bodyJson = $body | ConvertTo-Json -Depth 5

    Write-Verbose "Creating test run for module: $Organization/$ModuleName/$ProviderName"
    if ($PSCmdlet.ShouldProcess("Module '$Organization/$ModuleName/$ProviderName'", "Create test run")) {
        return Invoke-TfcApi -Uri $uri -Method POST -Body $bodyJson
    }
}
