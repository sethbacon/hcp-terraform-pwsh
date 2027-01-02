<#
.SYNOPSIS
    Lists links between the outputs of Stacks
.DESCRIPTION
    Shows which Stacks use the published outputs of a Stack (downstream), or whose outputs the Stack itself uses (upstream).
.PARAMETER StackId
    The ID of the Stack (format: st-xxxxx)
.PARAMETER Direction
    downstream for the Stacks that use the outputs of this one, upstream for the Stacks whose outputs this one uses
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Sort
    Sort by deployment, stack_name, upstream_name or upstream_publish_output_address. A minus sign in front reverses the order
.EXAMPLE
    Get-TfcStackOutputConsumer -StackId "st-123" -Direction downstream
#>
function Get-TfcStackOutputConsumer {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('downstream', 'upstream')]
        [string]$Direction,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [ValidateSet('deployment', '-deployment', 'stack_name', '-stack_name', 'upstream_name', '-upstream_name', 'upstream_publish_output_address', '-upstream_publish_output_address')]
        [string]$Sort
    )

    $uri = "/stacks/$StackId/stack-output-consumers/$Direction$(ConvertTo-FilterQuery @{ sort = $Sort })"
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
