<#
.SYNOPSIS
    Sets tag bindings for a project
.DESCRIPTION
    Creates or updates tag bindings for a project. Each tag binding is a key-value pair. Other tags stay, unless -Replace is
    given.
.PARAMETER ProjectId
    The project ID
.PARAMETER TagBindings
    Array of hashtables with 'key' and 'value' properties representing tag bindings. With -Replace it may be an empty list,
    which removes all tags
.PARAMETER Replace
    Remove the tags of the project that are not in TagBindings
.EXAMPLE
    Set-TfcProjectTagBinding -ProjectId "prj-abc123" -TagBindings @(@{key="env"; value="production"}, @{key="team"; value="platform"})
.EXAMPLE
    Set-TfcProjectTagBinding -ProjectId "prj-abc123" -TagBindings @() -Replace
.OUTPUTS
    PSCustomObject representing the updated tag bindings
#>
function Set-TfcProjectTagBinding {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectId,

        [Parameter(Mandatory = $true)]
        [AllowEmptyCollection()]
        [hashtable[]]$TagBindings,

        [Parameter(Mandatory = $false)]
        [switch]$Replace
    )

    if (-not $TagBindings -and -not $Replace) {
        throw "TagBindings is empty. Add -Replace to remove all tags."
    }

    Initialize-TfcConnection

    $body = @{
        data = @(ConvertTo-TagBinding $TagBindings)
    } | ConvertTo-Json -Depth 10

    # POST keeps the other tags, PATCH removes them.
    $method, $action = if ($Replace) { 'PATCH', 'Replace all tag bindings' } else { 'POST', 'Set tag bindings' }
    if ($PSCmdlet.ShouldProcess("Project: $ProjectId", $action)) {
        Write-Verbose "Setting tag bindings for project: $ProjectId"
        Invoke-TfcApi -Uri "/projects/$ProjectId/relationships/tag-bindings" -Method $method -Body $body | Out-Null
        return Get-TfcProjectTagBinding -ProjectId $ProjectId
    }
}
