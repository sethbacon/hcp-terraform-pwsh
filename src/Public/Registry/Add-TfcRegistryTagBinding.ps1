<#
.SYNOPSIS
    Adds tags to several modules, providers or component configurations
.DESCRIPTION
    Adds tags to up to 100 registry entries of the same type, and keeps the other tags. HCP Terraform does this in the background:
    Get-TfcRegistryTagBindingStatus tells when it is done.
.PARAMETER Type
    The type of the entries: modules, providers or components
.PARAMETER Id
    The IDs of the entries
.PARAMETER TagBindings
    The tags, each a hashtable with a key and optionally a value. At most 30
.EXAMPLE
    $job = Add-TfcRegistryTagBinding -Type "modules" -Id "mod-123", "mod-456" -TagBindings @{ key = "department"; value = "network" }
    Get-TfcRegistryTagBindingStatus -BulkActionId $job.data.id
#>
function Add-TfcRegistryTagBinding {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('modules', 'providers', 'components')]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [string[]]$Id,

        [Parameter(Mandatory = $true)]
        [hashtable[]]$TagBindings
    )

    $body = @{
        data = @{
            type          = 'tag-binding-bulk-actions'
            relationships = @{
                targets        = @{ data = @($Id | ForEach-Object { @{ id = $_; type = "registry-$Type" } }) }
                'tag-bindings' = @{ data = @(ConvertTo-TagBinding $TagBindings) }
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Registry ${Type}: $($Id -join ', ')", "Add tag bindings")) {
        return Invoke-TfcApi -Uri "/tag-bindings/bulk-actions/add" -Method POST -Body $body
    }
}
