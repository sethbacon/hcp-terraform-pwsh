<#
.SYNOPSIS
    Updates a variable in a variable set
.DESCRIPTION
    Updates an existing variable within a variable set
.PARAMETER VariableSetId
    The variable set ID
.PARAMETER VariableId
    The variable ID to update
.PARAMETER Key
    The new variable name/key
.PARAMETER Value
    The new variable value
.PARAMETER Description
    The new description
.PARAMETER Category
    The variable category ('terraform' or 'env')
.PARAMETER Sensitive
    Whether the variable is sensitive
.PARAMETER HCL
    Whether the variable should be parsed as HCL
.EXAMPLE
    Update-TfcVariableSetVariable -VariableSetId "varset-abc123" -VariableId "var-xyz789" -Value "new-value"
#>
function Update-TfcVariableSetVariable {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$VariableSetId,
        [Parameter(Mandatory = $true)]
        [string]$VariableId,
        [Parameter(Mandatory = $false)]
        [string]$Key,
        [Parameter(Mandatory = $false)]
        [string]$Value,
        [Parameter(Mandatory = $false)]
        [string]$Description,
        [Parameter(Mandatory = $false)]
        [ValidateSet('terraform', 'env')]
        [string]$Category,
        [Parameter(Mandatory = $false)]
        [bool]$Sensitive,
        [Parameter(Mandatory = $false)]
        [bool]$HCL
    )

    Initialize-TfcConnection

    Write-VariableTextWarning -Name $(if ($Key) { $Key } else { $VariableId }) -Value $Value -Category $Category -Hcl $HCL

    $body = @{
        data = @{
            type = "vars"
            id = $VariableId
            attributes = @{}
        }
    }

    if ($PSBoundParameters.ContainsKey('Key')) { $body.data.attributes.key = $Key }
    if ($PSBoundParameters.ContainsKey('Value')) { $body.data.attributes.value = $Value }
    if ($PSBoundParameters.ContainsKey('Description')) { $body.data.attributes.description = $Description }
    if ($Category) { $body.data.attributes.category = $Category }
    if ($PSBoundParameters.ContainsKey('Sensitive')) { $body.data.attributes.sensitive = $Sensitive }
    if ($PSBoundParameters.ContainsKey('HCL')) { $body.data.attributes.hcl = $HCL }

    $requestBody = $body | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Variable '$VariableId'", "Update variable in variable set '$VariableSetId'")) {
        Write-Verbose "Updating variable '$VariableId' in variable set: $VariableSetId"
        return Invoke-TfcApi -Uri "/varsets/$VariableSetId/relationships/vars/$VariableId" -Method PATCH -Body $requestBody
    }
}
