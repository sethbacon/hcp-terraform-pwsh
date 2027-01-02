# The update of the module and the notice about a new version. Nothing asks the PowerShell Gallery here.

BeforeAll {
    $script:output = Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud'
    Import-Module (Join-Path $output 'TerraformCloud.psd1') -Force
}

AfterAll {
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Update-TfcModule' {
    BeforeEach {
        $script:newest = '2.1.0'
        Mock Get-ModuleInstallation -ModuleName TerraformCloud { [pscustomobject]@{ Version = [version]'2.0.0'; Repository = 'Company'; Scope = 'AllUsers' } }
        Mock Find-PSResource -ModuleName TerraformCloud { [pscustomobject]@{ Version = $newest } }
        Mock Update-PSResource -ModuleName TerraformCloud { [pscustomobject]@{ Version = $newest } }
    }

    It 'installs the newest version from where the module came, in the same scope' {
        $result = Update-TfcModule -Confirm:$false -WarningVariable warning -WarningAction SilentlyContinue

        "$($result.CurrentVersion) $($result.NewestVersion) $($result.Installed)" | Should -Be '2.0.0 2.1.0 True'
        "$warning" | Should -BeLike '*still uses version 2.0.0*'
        Should -Invoke Find-PSResource -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Repository -eq 'Company' -and $Name -eq 'TerraformCloud' }
        Should -Invoke Update-PSResource -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Repository -eq 'Company' -and $Name -eq 'TerraformCloud' -and $Version -eq '[2.1.0]' -and $Scope -eq 'AllUsers' -and $TrustRepository }
    }

    It 'installs nothing with -WhatIf, and shows the newest version' {
        $result = Update-TfcModule -WhatIf

        "$($result.NewestVersion) $($result.Installed)" | Should -Be '2.1.0 False'
        Should -Invoke Update-PSResource -ModuleName TerraformCloud -Times 0 -Exactly
    }

    It 'installs nothing when the newest version is <_>' -ForEach '2.0.0', '1.9.0' {
        $script:newest = $_

        (Update-TfcModule -Confirm:$false).Installed | Should -BeFalse
        Should -Invoke Update-PSResource -ModuleName TerraformCloud -Times 0 -Exactly
    }

    It 'installs a new major version with -Force' {
        $script:newest = '3.0.0'

        (Update-TfcModule -Force -Confirm:$false -WarningAction SilentlyContinue).Installed | Should -BeTrue
    }

    It 'does not install a new major version where nobody can answer the question' {
        # A PowerShell of its own has no one to ask, like a pipeline.
        $shell = [powershell]::Create()
        try {
            $answer = $shell.AddScript({
                    param($Path)
                    Import-Module $Path -Force
                    $global:installed = $false
                    & (Get-Module TerraformCloud) {
                        function script:Get-ModuleInstallation { [pscustomobject]@{ Version = [version]'2.0.0'; Repository = 'Company'; Scope = 'CurrentUser' } }
                        function script:Find-PSResource { [pscustomobject]@{ Version = '3.0.0' } }
                        function script:Update-PSResource { $global:installed = $true }
                    }
                    $message = try { Update-TfcModule -Confirm:$false 3>$null; 'no error' } catch { "$_" }
                    @{ message = $message; installed = $global:installed }
                }).AddArgument((Join-Path $output 'TerraformCloud.psd1')).Invoke()
        } finally { $shell.Dispose() }

        $answer[0].message | Should -BeLike '*3.0.0 is a new major version*-Force*'
        $answer[0].installed | Should -BeFalse
    }

    It 'says what to do when the module was not installed from a repository' {
        Mock Get-ModuleInstallation -ModuleName TerraformCloud

        { Update-TfcModule -Confirm:$false } | Should -Throw '*not installed from a repository*Install-Module*'
    }

    It 'says what to do in an older PowerShell' {
        Mock Get-Command -ModuleName TerraformCloud -ParameterFilter { $Name -eq 'Update-PSResource' }

        { Update-TfcModule -Confirm:$false } | Should -Throw '*7.4*Update-Module TerraformCloud*'
    }
}

Describe 'The notice about a new version' {
    BeforeEach {
        $script:saved = $env:TFC_UPDATE_CHECK
        $env:TFC_UPDATE_CHECK = $null
        $script:folder = Join-Path $TestDrive ([guid]::NewGuid())
        $script:file = Join-Path $folder 'newest-version.txt'
        function Set-Newest([string]$Version, [int]$HoursAgo) {
            New-Item $folder -ItemType Directory -Force | Out-Null
            [System.IO.File]::WriteAllText($file, $Version)
            [System.IO.File]::SetLastWriteTimeUtc($file, [datetime]::UtcNow.AddHours(-$HoursAgo))
        }
        function Show-Notice { InModuleScope TerraformCloud -Parameters @{ folder = $folder } { param($folder) Show-UpdateNotice -Folder $folder } 6>&1 }
        Mock Test-InteractiveSession -ModuleName TerraformCloud { $true }
        Mock Get-ModuleInstallation -ModuleName TerraformCloud { [pscustomobject]@{ Version = [version]'2.0.0'; Repository = 'Company'; Scope = 'CurrentUser' } }
        Mock Start-UpdateCheck -ModuleName TerraformCloud
    }

    AfterEach { $env:TFC_UPDATE_CHECK = $saved }

    It 'appears when a newer version is known: <version>, <shown>' -ForEach @(
        @{ version = '2.1.0'; shown = $true }
        @{ version = '10.0.0'; shown = $true }
        @{ version = '2.0.0'; shown = $false }
        @{ version = '1.9.9'; shown = $false }
        @{ version = ''; shown = $false }
        @{ version = 'no version'; shown = $false }
    ) {
        Set-Newest $version 1
        $notice = "$(Show-Notice)"
        if ($shown) { $notice | Should -BeLike "TerraformCloud $version is available*2.0.0*Update-TfcModule*TFC_UPDATE_CHECK*" } else { $notice | Should -BeNullOrEmpty }
        Should -Invoke Start-UpdateCheck -ModuleName TerraformCloud -Times 0 -Exactly
    }

    It 'asks the repository the first time, and then once a day' {
        Show-Notice | Should -BeNullOrEmpty
        Should -Invoke Start-UpdateCheck -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Repository -eq 'Company' -and $Path -eq $file }

        # The check is a mock that writes nothing, like one that failed.
        Show-Notice
        Should -Invoke Start-UpdateCheck -ModuleName TerraformCloud -Times 1 -Exactly

        Set-Newest '2.1.0' 25
        Show-Notice | Should -Not -BeNullOrEmpty
        Show-Notice | Should -Not -BeNullOrEmpty
        Should -Invoke Start-UpdateCheck -ModuleName TerraformCloud -Times 2 -Exactly
    }

    It 'neither appears nor asks: <why>' -ForEach @(
        @{ why = 'TFC_UPDATE_CHECK is false'; setting = 'False' }
        @{ why = 'TFC_UPDATE_CHECK is 0'; setting = '0' }
        @{ why = 'nobody can read it'; setting = '' }
        @{ why = 'the module was not installed'; setting = '' }
    ) {
        Set-Newest '2.1.0' 25
        $env:TFC_UPDATE_CHECK = $setting
        if ($why -like 'nobody*') { Mock Test-InteractiveSession -ModuleName TerraformCloud { $false } }
        if ($why -like '*not installed') { Mock Get-ModuleInstallation -ModuleName TerraformCloud }

        Show-Notice | Should -BeNullOrEmpty
        Should -Invoke Start-UpdateCheck -ModuleName TerraformCloud -Times 0 -Exactly
    }

    It 'never stops the module from loading' {
        Mock Get-ModuleInstallation -ModuleName TerraformCloud { throw 'broken file' }
        { Show-Notice } | Should -Not -Throw
    }

    It 'works in a home folder that does not have the folder yet' -Skip:(-not $IsLinux) {
        $before = $env:XDG_DATA_HOME
        try {
            $env:XDG_DATA_HOME = Join-Path $TestDrive 'new' 'data'
            InModuleScope TerraformCloud { Show-UpdateNotice }
        } finally { if ($before) { $env:XDG_DATA_HOME = $before } else { Remove-Item env:XDG_DATA_HOME } }

        Should -Invoke Start-UpdateCheck -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Path -eq (Join-Path $TestDrive 'new' 'data' 'TerraformCloud' 'newest-version.txt') }
        Join-Path $TestDrive 'new' 'data' 'TerraformCloud' 'newest-version.txt' | Should -Exist
    }

    It 'the module loads without an error when there is no home folder' -Skip:$IsWindows {
        $before = $env:HOME, $env:XDG_DATA_HOME
        try {
            $env:HOME = Join-Path $TestDrive 'missing'
            Remove-Item env:XDG_DATA_HOME -ErrorAction SilentlyContinue
            $answer = & (Get-Process -Id $PID).Path -NoProfile -NonInteractive -Command "Import-Module '$((Resolve-Path $output).Path)/TerraformCloud.psd1'" 2>&1 | Out-String
        } finally {
            $env:HOME = $before[0]
            if ($before[1]) { $env:XDG_DATA_HOME = $before[1] }
        }
        $answer | Should -BeNullOrEmpty
    }

    It 'is the last step when the module loads' {
        (Get-Content (Join-Path $output 'TerraformCloud.psm1') | Where-Object { $_ })[-1] | Should -Be 'Show-UpdateNotice'
    }
}

Describe 'The parts of the notice' {
    It 'an interactive session: <why>, <expected>' -ForEach @(
        @{ why = 'a terminal'; expected = $true; variable = ''; redirected = $false; arguments = 'pwsh', '-NoLogo', '-NoExit' }
        @{ why = 'redirected'; expected = $false; variable = ''; redirected = $true; arguments = , 'pwsh' }
        @{ why = '-NonInteractive'; expected = $false; variable = ''; redirected = $false; arguments = 'pwsh', '-NonInteractive' }
        @{ why = 'CI'; expected = $false; variable = 'CI'; redirected = $false; arguments = , 'pwsh' }
        @{ why = 'TF_BUILD'; expected = $false; variable = 'TF_BUILD'; redirected = $false; arguments = , 'pwsh' }
        @{ why = 'BUILD_ID'; expected = $false; variable = 'BUILD_ID'; redirected = $false; arguments = , 'pwsh' }
    ) {
        $before = $env:CI, $env:TF_BUILD, $env:BUILD_ID
        try {
            $env:CI, $env:TF_BUILD, $env:BUILD_ID = $null, $null, $null
            if ($variable) { Set-Item "env:$variable" 'true' }
            InModuleScope TerraformCloud -Parameters @{ redirected = $redirected; arguments = $arguments } { param($redirected, $arguments) Test-InteractiveSession -Redirected $redirected -Arguments $arguments } | Should -Be $expected
        } finally { $env:CI, $env:TF_BUILD, $env:BUILD_ID = $before }
    }

    It 'reads how the module was installed: <scope>' -ForEach @(
        @{ scope = 'CurrentUser'; location = '/home/someone/.local/share/powershell/Modules' }
        @{ scope = 'AllUsers'; location = if ($IsWindows) { Join-Path $env:ProgramFiles 'PowerShell' 'Modules' } else { '/usr/local/share/powershell/Modules' } }
    ) {
        $copy = Join-Path $TestDrive $scope 'TerraformCloud'
        Copy-Item $output $copy -Recurse
        @{ Version = '2.0.0'; Repository = 'Company'; InstalledLocation = $location } | Export-Clixml (Join-Path $copy 'PSGetModuleInfo.xml')
        $module = Import-Module (Join-Path $copy 'TerraformCloud.psd1') -Force -PassThru
        try { $installation = & $module { Get-ModuleInstallation } } finally {
            Remove-Module $module -Force
            Import-Module (Join-Path $output 'TerraformCloud.psd1') -Force
        }

        $installation.Version | Should -Be ([version]'2.0.0')
        "$($installation.Repository) $($installation.Scope)" | Should -Be "Company $scope"
    }

    It 'a module that was built here is not installed' {
        InModuleScope TerraformCloud { Get-ModuleInstallation } | Should -BeNullOrEmpty
    }

    It 'the check writes the newest version in the background' {
        $standIn = Join-Path $TestDrive 'stand-in.ps1'
        Set-Content $standIn 'param($Name, $Type, $Repository) [System.Threading.Thread]::Sleep(500); if ($Repository -eq "Company" -and $Name -eq "TerraformCloud") { [pscustomobject]@{ Version = "2.1.0" } }'
        $target = Join-Path $TestDrive 'newest.txt'
        Set-Content $target '' -NoNewline

        InModuleScope TerraformCloud -Parameters @{ target = $target; standIn = $standIn } { param($target, $standIn) Start-UpdateCheck -Repository Company -Path $target -Command $standIn } | Should -BeNullOrEmpty
        [System.IO.File]::ReadAllText($target) | Should -BeNullOrEmpty -Because 'it does not wait for the answer'
        for ($i = 0; $i -lt 100 -and -not [System.IO.File]::ReadAllText($target); $i++) { Start-Sleep -Milliseconds 100 }
        [System.IO.File]::ReadAllText($target) | Should -Be '2.1.0'
        Get-Job | Should -BeNullOrEmpty
    }
}

# A PowerShell with a home folder of its own installs the module from a folder with packages and updates it. Windows does not
# let a test choose the home folder, so it only runs there in GitHub Actions, where the computer is thrown away.
Describe 'With a real repository' -Skip:($IsWindows -and -not $env:GITHUB_ACTIONS) {
    BeforeAll {
        $child = Join-Path $TestDrive 'child.ps1'
        Set-Content $child @'
param($Source, $Folder)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repository = New-Item (Join-Path $Folder 'repository') -ItemType Directory
Register-PSResourceRepository -Name TfcTest -Uri $repository.FullName
foreach ($version in '90.0.0', '91.0.0') {
    $package = New-Item (Join-Path $Folder $version 'TerraformCloud') -ItemType Directory
    Copy-Item (Join-Path $Source '*') $package -Recurse
    $manifest = Join-Path $package 'TerraformCloud.psd1'
    (Get-Content $manifest -Raw) -replace "ModuleVersion = '[^']+'", "ModuleVersion = '$version'" | Set-Content $manifest
    Publish-PSResource -Path $package -Repository TfcTest
}
Install-PSResource TerraformCloud -Version 90.0.0 -Repository TfcTest -TrustRepository
Import-Module TerraformCloud -RequiredVersion 90.0.0
$file = Join-Path $Folder 'newest.txt'
[System.IO.File]::WriteAllText($file, '')
& (Get-Module TerraformCloud) { Start-UpdateCheck -Repository TfcTest -Path $args[0] } $file
for ($i = 0; $i -lt 200 -and -not [System.IO.File]::ReadAllText($file); $i++) { Start-Sleep -Milliseconds 100 }
$refused = try { Update-TfcModule -Confirm:$false 3>$null; 'no error' } catch { "$_" }
$between = @((Get-Module TerraformCloud -ListAvailable).Version | ForEach-Object { "$_" })
$result = Update-TfcModule -Force -Confirm:$false 3>$null
@{ powershell = "$($PSVersionTable.PSVersion)"; check = [System.IO.File]::ReadAllText($file); refused = $refused; between = $between; installed = $result.Installed
    versions = @((Get-Module TerraformCloud -ListAvailable).Version | Sort-Object | ForEach-Object { "$_" }) } | ConvertTo-Json -Compress
'@
        $names = 'HOME', 'XDG_DATA_HOME', 'XDG_CONFIG_HOME', 'XDG_CACHE_HOME', 'PSModulePath'
        $before = $names | ForEach-Object { [System.Environment]::GetEnvironmentVariable($_) }
        $home2 = New-Item (Join-Path $TestDrive 'home') -ItemType Directory
        try {
            if (-not $IsWindows) { $env:HOME = $home2.FullName }
            New-Item (Join-Path $home2 '.config') -ItemType Directory | Out-Null # without it, NuGet writes into the current folder
            $names | Select-Object -Skip 1 | ForEach-Object { Remove-Item "env:$_" -ErrorAction SilentlyContinue }
            $answer = & (Get-Process -Id $PID).Path -NoProfile -NonInteractive -File $child (Resolve-Path $output).Path $TestDrive 2>&1 | Out-String
        } finally {
            for ($i = 0; $i -lt $names.Count; $i++) { if ($before[$i]) { Set-Item "env:$($names[$i])" $before[$i] } }
        }
        $script:result = try { $answer.Trim().Split("`n")[-1] | ConvertFrom-Json -ErrorAction Stop } catch { throw "The other PowerShell failed: $answer" }
    }

    It 'the check finds the newest version' { $result.check | Should -Be '91.0.0' }

    It 'a new major version is not installed without -Force' {
        $result.refused | Should -BeLike '*91.0.0 is a new major version*'
        $result.between | Should -Be '90.0.0'
    }

    It 'the update installs it next to the old one' {
        $result.installed | Should -BeTrue
        $result.versions | Should -Be '90.0.0', '91.0.0'
    }
}
