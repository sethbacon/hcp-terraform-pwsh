<#
.SYNOPSIS
    Checks the address of a server
.DESCRIPTION
    Returns the address without the suffix and without a slash at the end. An address without https:// gets it. A token must not
    go to another computer without encryption, so http is refused there.
#>
function ConvertTo-ServerUri {
    [OutputType([uri])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Variable,

        [Parameter(Mandatory = $true)]
        [string]$Address,

        # A part at the end that is not part of the address of the server
        [Parameter(Mandatory = $true)]
        [string]$Suffix,

        # What may follow the name of the server
        [Parameter(Mandatory = $false)]
        [string]$Path = ''
    )

    if ($Address -notmatch '://') { $Address = "https://$Address" }
    $Address = $Address -replace "($([regex]::Escape($Suffix)))?/*$"
    if ($Address -notmatch "^https?://[^/?#@\s]+($([regex]::Escape($Path)))?$") {
        throw "$Variable is not the address of a server, such as https://tfe.example.com$(if ($Path) { ':8443' })"
    }

    $server = [uri]$Address
    if ($server.Scheme -ne 'https' -and -not $server.IsLoopback) {
        throw "$Variable would send your token to $($server.Host) without encryption. Use https, http works only for a server on this computer."
    }
    return $server
}
