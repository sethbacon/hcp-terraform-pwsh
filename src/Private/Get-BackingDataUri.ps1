# The address that deletes or restores the files of a plan, apply, assessment, configuration version or state version.
function Get-BackingDataUri {
    [OutputType([string])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [string]$Id,

        [Parameter(Mandatory = $true)]
        [ValidateSet('soft-delete', 'permanently-delete', 'restore')]
        [string]$Action
    )

    $path = @{
        'plan'                  = 'plans'
        'apply'                 = 'applies'
        'assessment'            = 'assessments'
        'configuration-version' = 'configuration-versions'
        'state-version'         = 'state-versions'
    }[$Type]
    $name = "$Action-backing-data"
    # These two have underscores in the address.
    if ($path -like '*-versions') { $name = $name.Replace('-', '_') }
    return "/$path/$Id/actions/$name"
}
