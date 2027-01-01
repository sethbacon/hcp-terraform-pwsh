<#
.SYNOPSIS
    Changes a saved view of the explorer
.DESCRIPTION
    Changes the name or the query of a saved view. What you leave out stays as it is.
.PARAMETER Organization
    The organization name
.PARAMETER ViewId
    The ID of the saved view (format: sq-xxxxx)
.PARAMETER Name
    The new name of the view
.PARAMETER Filter
    Optional filters, each a hashtable with the keys Field, Operator and Value. A row must match all of them. They replace the existing ones; an empty list removes them
.PARAMETER Sort
    Optional fields to sort by; a leading hyphen reverses the order
.PARAMETER Field
    Optional fields to return. An empty list returns all
.EXAMPLE
    Update-TfcExplorerView -Organization "my-org" -ViewId "sq-abc123" -Name "Workspaces with drift"
.EXAMPLE
    Update-TfcExplorerView -Organization "my-org" -ViewId "sq-abc123" -Filter @{ Field = "project_name"; Operator = "is"; Value = "web" }
#>
function Update-TfcExplorerView {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$ViewId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [hashtable[]]$Filter,

        [Parameter(Mandatory = $false)]
        [string[]]$Sort,

        [Parameter(Mandatory = $false)]
        [string[]]$Field
    )

    if ($PSCmdlet.ShouldProcess("Explorer view: $ViewId", "Update explorer view")) {
        $uri = "/organizations/$Organization/explorer/views/$ViewId"

        # The API wants the name and the whole query, so the rest comes from the existing view.
        $current = (Invoke-TfcApi -Uri $uri).data.attributes
        $type = [string]$current.query.type
        # It returns the names of types, fields and operators with hyphens, but takes them with underscores.
        if (-not $PSBoundParameters.ContainsKey('Filter')) {
            $Filter = @(foreach ($item in $current.query.filter) {
                    foreach ($property in $item.PSObject.Properties) {
                        foreach ($condition in $property.Value.PSObject.Properties) {
                            @{ Field = $property.Name -replace '-', '_'; Operator = $condition.Name -replace '-', '_'; Value = $condition.Value }
                        }
                    }
                })
        }
        if (-not $PSBoundParameters.ContainsKey('Sort')) { $Sort = $current.query.sort }
        if (-not $PSBoundParameters.ContainsKey('Field')) { $Field = $current.query.fields.PSObject.Properties.Value }
        $query = @{
            type   = $type
            filter = @(ConvertTo-ExplorerFilter $Filter)
            sort   = @($Sort | Where-Object { $_ })
            fields = @{ $type = @($Field | Where-Object { $_ }) }
        }

        $body = @{
            data = @{
                id         = $ViewId
                type       = 'explorer-saved-queries'
                attributes = @{ name = $(if ($PSBoundParameters.ContainsKey('Name')) { $Name } else { $current.name }); query = $query }
            }
        } | ConvertTo-Json -Depth 10
        return Invoke-TfcApi -Uri $uri -Method PATCH -Body $body
    }
}
