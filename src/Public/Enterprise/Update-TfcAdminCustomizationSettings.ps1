<#
.SYNOPSIS
    Changes texts and links of Terraform Enterprise
.DESCRIPTION
    Changes what users see on the pages of Terraform Enterprise. The texts can have HTML. Settings that are not given stay as they are.
    Only for site administrators of Terraform Enterprise.
.PARAMETER SupportEmailAddress
    The address for support in emails of Terraform Enterprise
.PARAMETER LoginHelp
    The text on the sign-in page
.PARAMETER Footer
    The text at the bottom of each page
.PARAMETER ErrorText
    The text on an error page
.PARAMETER NewUserText
    The text for users who are not in an organization yet
.PARAMETER InternalSupportUrl
    The address of the support link in the help menu
.PARAMETER InternalDocumentationUrl
    The address of the documentation link in the help menu
.PARAMETER InternalTutorialsUrl
    The address of the tutorials link in the help menu
.PARAMETER AvatarSources
    Where pictures of users come from, such as @{ source = 'gravatar'; enabled = $false }
.EXAMPLE
    Update-TfcAdminCustomizationSettings -LoginHelp "Sign in with your company account."
#>
function Update-TfcAdminCustomizationSettings {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $false)]
        [string]$SupportEmailAddress,

        [Parameter(Mandatory = $false)]
        [string]$LoginHelp,

        [Parameter(Mandatory = $false)]
        [string]$Footer,

        [Parameter(Mandatory = $false)]
        [string]$ErrorText,

        [Parameter(Mandatory = $false)]
        [string]$NewUserText,

        [Parameter(Mandatory = $false)]
        [string]$InternalSupportUrl,

        [Parameter(Mandatory = $false)]
        [string]$InternalDocumentationUrl,

        [Parameter(Mandatory = $false)]
        [string]$InternalTutorialsUrl,

        [Parameter(Mandatory = $false)]
        [hashtable[]]$AvatarSources
    )

    $body = ConvertTo-AdminSettingBody -Parameters $PSBoundParameters -Type 'customization-settings' -Rename @{ ErrorText = 'error'; NewUserText = 'new-user' }

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Change the customization settings')) {
        return Invoke-TfcApi -Uri '/admin/customization-settings' -Method PATCH -Body $body
    }
}
