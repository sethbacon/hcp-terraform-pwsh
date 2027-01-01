<#
.SYNOPSIS
    Creates a variable in a variable set
.DESCRIPTION
    Creates a new variable within a variable set, supporting both Terraform and environment variable categories
.PARAMETER VariableSetId
    The variable set ID
.PARAMETER Key
    The variable name/key
.PARAMETER Value
    The variable value
.PARAMETER Description
    Optional description for the variable
.PARAMETER Category
    The variable category ('terraform' or 'env', default: 'terraform')
.PARAMETER Sensitive
    Whether the variable is sensitive (default: false)
.PARAMETER HCL
    Whether the variable should be parsed as HCL (default: false)
.EXAMPLE
    New-TfcVariableSetVariable -VariableSetId "varset-abc123" -Key "region" -Value "us-east-1" -Category "terraform"
#>
function New-TfcVariableSetVariable {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$VariableSetId,
        [Parameter(Mandatory = $true)]
        [string]$Key,
        [Parameter(Mandatory = $true)]
        [string]$Value,
        [Parameter(Mandatory = $false)]
        [string]$Description,
        [Parameter(Mandatory = $false)]
        [ValidateSet('terraform', 'env')]
        [string]$Category = 'terraform',
        [Parameter(Mandatory = $false)]
        [bool]$Sensitive = $false,
        [Parameter(Mandatory = $false)]
        [bool]$HCL = $false
    )

    Initialize-TfcConnection

    Write-VariableTextWarning -Name $Key -Value $Value -Category $Category -Hcl $HCL

    $body = @{
        data = @{
            type = "vars"
            attributes = @{
                key = $Key
                value = $Value
                category = $Category
                sensitive = $Sensitive
                hcl = $HCL
            }
        }
    }

    if ($Description) {
        $body.data.attributes.description = $Description
    }

    $requestBody = $body | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Variable Set '$VariableSetId'", "Create variable '$Key'")) {
        Write-Verbose "Creating variable '$Key' in variable set: $VariableSetId"
        return Invoke-TfcApi -Uri "/varsets/$VariableSetId/relationships/vars" -Method POST -Body $requestBody
    }
}
