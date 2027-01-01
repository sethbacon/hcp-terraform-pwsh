<#
.SYNOPSIS
    Finds the variable of a workspace that has a certain key
.DESCRIPTION
    Keys are case-sensitive, and a Terraform variable and an environment variable can have the same one. Fails unless exactly one
    variable is meant.
#>
function Find-WorkspaceVariable {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [string]$Key,

        # Chooses between variables with the same key. A single one is found in any category.
        [Parameter(Mandatory = $false)]
        [string]$Category
    )

    $found = @((Get-TfcWorkspaceVariable -WorkspaceId $WorkspaceId).data | Where-Object { $_.attributes.key -ceq $Key })
    if ($found.Count -eq 0) { throw "Variable '$Key' not found in workspace $WorkspaceId" }

    if ($found.Count -gt 1 -and $Category) { $found = @($found | Where-Object { $_.attributes.category -eq $Category }) }
    if ($found.Count -ne 1) {
        $list = ($found | ForEach-Object { "$($_.id) ($($_.attributes.category))" }) -join ', '
        throw "Workspace $WorkspaceId has several variables '$Key': $list. Use -VariableId to choose one."
    }
    return $found[0]
}
