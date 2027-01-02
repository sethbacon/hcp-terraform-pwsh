<#
.SYNOPSIS
    Lists deleted workspaces and Stacks that can be restored
.DESCRIPTION
    Retrieves the deleted workspaces and Stacks of an organization that are still kept, and until when. The organization has to have this
    turned on, with Update-TfcOrganization -RecoverableItemsEnabled $true.
.PARAMETER Organization
    The organization name
.PARAMETER Search
    Only list items with this text in their name or the name of their project
.PARAMETER Type
    Only list workspaces or stacks
.PARAMETER HasResources
    Only list items that still managed resources when they were deleted
.PARAMETER ExpiresAfter
    Only list items that are kept until after this time
.PARAMETER Sort
    Sort by expires_at, recoverable_name or unmanaged_resources. A minus sign in front reverses the order
.PARAMETER Include
    Also return these related objects, under "included": recoverable, deleted_by or project
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRecoverableItem -Organization "my-org" -Type workspaces -Sort expires_at
#>
function Get-TfcRecoverableItem {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [ValidateSet('workspaces', 'stacks')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [switch]$HasResources,

        [Parameter(Mandatory = $false)]
        [datetime]$ExpiresAfter,

        [Parameter(Mandatory = $false)]
        [ValidateSet('expires_at', '-expires_at', 'recoverable_name', '-recoverable_name', 'unmanaged_resources', '-unmanaged_resources')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [ValidateSet('recoverable', 'deleted_by', 'project')]
        [string[]]$Include,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $filters = [ordered]@{
        'filter[search]'                   = $Search
        'filter[recoverable_type]'         = $Type
        'filter[having_managed_resources]' = $(if ($HasResources) { $true })
        'filter[expires_after]'            = $ExpiresAfter
        sort                               = $Sort
        include                            = $Include
    }
    return Invoke-TfcApi -Uri "/organizations/$Organization/recoverable-items$(ConvertTo-FilterQuery $filters)" -AllPages:$AllPages
}
