<#
.SYNOPSIS
    Converts the values for the variables of a no-code module to the form of the API
.DESCRIPTION
    Takes hashtables with the names of the variables. A text is sent as it is, and anything else as HCL.
#>
function ConvertTo-NoCodeVariable {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [hashtable]$Variables,

        [Parameter(Mandatory = $false)]
        [hashtable]$SensitiveVariables
    )

    foreach ($group in @{ values = $Variables; sensitive = $false }, @{ values = $SensitiveVariables; sensitive = $true }) {
        if (-not $group['values']) { continue }
        foreach ($key in $group['values'].Keys | Sort-Object) {
            $value = $group['values'][$key]
            # HCP Terraform would evaluate ${...} and %{...} in a text. The run then fails with the value in its log.
            $isHcl = $value -isnot [string] -or $value -match '[$%]\{'
            @{
                type = 'vars'
                attributes = @{
                    key       = $key
                    value     = if ($isHcl) { ConvertTo-HclValue $value } else { $value }
                    category  = 'terraform'
                    hcl       = $isHcl
                    sensitive = $group['sensitive']
                }
            }
        }
    }
}
