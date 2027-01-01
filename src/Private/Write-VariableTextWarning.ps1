<#
.SYNOPSIS
    Warns about a text that HCP Terraform would evaluate in a Terraform variable
.DESCRIPTION
    HCP Terraform writes the value of a Terraform variable that is not HCL into a variables file without escaping it. A text with
    ${ or %{ is an expression there, so the runs fail. $${ and %%{ are the escaped forms.
    The warning leaves out the value, because it can be sensitive.
#>
function Write-VariableTextWarning {
    [CmdletBinding()]
    param(
        # The key of the variable, or its ID
        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Value,

        # Empty when it is not known
        [Parameter(Mandatory = $false)]
        [string]$Category,

        [Parameter(Mandatory = $false)]
        [bool]$Hcl
    )

    if ($Hcl -or $Category -eq 'env' -or $Value -notmatch '(?<!\$)\$\{|(?<!%)%\{') { return }

    Write-Warning ("The value for '$Name' contains " + '${ or %{. HCP Terraform evaluates these in a Terraform variable, and its runs can fail. To keep them as text, write $${ or %%{ instead.')
}
