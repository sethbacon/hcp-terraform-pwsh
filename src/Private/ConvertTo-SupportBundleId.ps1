# The ID of a support bundle is a time such as 2027-01-31T09:21:06Z. PowerShell makes a time of it when it reads an answer, and
# the text of that has another format.
function ConvertTo-SupportBundleId {
    [OutputType([string])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [object]$Id
    )

    if ($Id -is [datetime]) { return $Id.ToUniversalTime().ToString("yyyy-MM-dd'T'HH:mm:ss.FFFFFFFK", [cultureinfo]::InvariantCulture) }
    return "$Id"
}
