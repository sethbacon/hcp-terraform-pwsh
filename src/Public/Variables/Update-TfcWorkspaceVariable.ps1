<#
.SYNOPSIS
    Updates a variable in a workspace
.DESCRIPTION
    Updates an existing variable in a Terraform Cloud workspace, which is found by its key or its ID. What is not given stays as it is
.PARAMETER WorkspaceId
    The workspace ID
.PARAMETER VariableId
    The ID of the variable to update
.PARAMETER Key
    The key of the variable to update, which is case-sensitive. With VariableId the new key
.PARAMETER Value
    The new variable value
.PARAMETER Category
    The variable category (terraform or env). If the workspace has a Terraform and an environment variable with this key, it chooses
    the one to update, otherwise it is the new category
.PARAMETER HCL
    Whether the variable should be parsed as HCL. -HCL:$false turns it off
.PARAMETER Sensitive
    Whether the variable is sensitive. HCP Terraform does not let you change this back
.PARAMETER Description
    The new description. An empty text removes it
.EXAMPLE
    Update-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "region" -Value "us-west-2"
.EXAMPLE
    Update-TfcWorkspaceVariable -WorkspaceId "ws-123" -VariableId "var-123" -Key "aws_region"

    Renames a variable
.OUTPUTS
    PSCustomObject representing the updated variable
#>
function Update-TfcWorkspaceVariable {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium', DefaultParameterSetName = 'Key')]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$VariableId,

        [Parameter(Mandatory = $true, Position = 1, ParameterSetName = 'Key')]
        [Parameter(Mandatory = $false, ParameterSetName = 'Id')]
        [string]$Key,

        [Parameter(Mandatory = $false, Position = 2)]
        [string]$Value,

        [Parameter(Mandatory = $false, Position = 3)]
        [ValidateSet('terraform', 'env')]
        [string]$Category,

        [Parameter(Mandatory = $false)]
        [switch]$HCL,

        [Parameter(Mandatory = $false)]
        [switch]$Sensitive,

        [Parameter(Mandatory = $false, Position = 4)]
        [string]$Description
    )

    if (-not (Test-WorkspaceIdFormat -WorkspaceId $WorkspaceId)) {
        throw "Invalid workspace ID format. Expected format: ws-xxxxxxxxxx"
    }

    $attributes = @{}
    if ($VariableId -and $PSBoundParameters.ContainsKey('Key')) { $attributes['key'] = $Key }
    if ($PSBoundParameters.ContainsKey('Value')) { $attributes['value'] = $Value }
    if ($PSBoundParameters.ContainsKey('Category')) { $attributes['category'] = $Category }
    if ($PSBoundParameters.ContainsKey('HCL')) { $attributes['hcl'] = $HCL.IsPresent }
    if ($PSBoundParameters.ContainsKey('Sensitive')) { $attributes['sensitive'] = $Sensitive.IsPresent }
    if ($PSBoundParameters.ContainsKey('Description')) { $attributes['description'] = $Description }

    if ($attributes.Count -eq 0) {
        throw "At least one attribute must be specified for update"
    }

    $current = @{ category = $Category; hcl = $HCL.IsPresent }
    if (-not $VariableId) {
        $variable = Find-WorkspaceVariable -WorkspaceId $WorkspaceId -Key $Key -Category $Category
        $VariableId = $variable.id
        if (-not $attributes.ContainsKey('category')) { $current['category'] = $variable.attributes.category }
        if (-not $attributes.ContainsKey('hcl')) { $current['hcl'] = [bool]$variable.attributes.hcl }
    }
    $label = if ($Key) { $Key } else { $VariableId }
    Write-VariableTextWarning -Name $label -Value $Value -Category $current.category -Hcl $current.hcl

    $body = @{
        data = @{
            id = $VariableId
            type = "vars"
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Updating variable '$label' in workspace: $WorkspaceId"
    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Update variable: $label")) {
        return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/vars/$VariableId" -Method PATCH -Body $body
    }
}
