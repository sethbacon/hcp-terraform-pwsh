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

    $tagBindingData = @($TagBindings | ForEach-Object {
        @{
            type = "tag-bindings"
            attributes = @{
                key   = $_.key
                value = $_.value
            }
        }
    })

    $body = @{
        data = $tagBindingData
    } | ConvertTo-Json -Depth 10

    if ($Replace) {
        if ($PSCmdlet.ShouldProcess("Project: $ProjectId", "Replace all tag bindings")) {
            Invoke-TfcApi -Uri "/projects/$ProjectId/relationships/tag-bindings" -Method PATCH -Body $body | Out-Null
            return Get-TfcProjectTagBinding -ProjectId $ProjectId
        }
        return
    }

    # This address keeps the other tags, while a PATCH to the one above removes them.
    if ($PSCmdlet.ShouldProcess("Project: $ProjectId", "Set tag bindings")) {
        Write-Verbose "Setting tag bindings for project: $ProjectId"
        return Invoke-TfcApi -Uri "/projects/$ProjectId/tag-bindings" -Method PATCH -Body $body
    }
}
