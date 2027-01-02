Describe 'Install-GalleryModule' {
    BeforeEach {
        $script = Join-Path $PSScriptRoot '..' '..' '..' '.github' 'scripts' 'Install-GalleryModule.ps1'
        $calls = @{ count = 0; failures = 0 }
        Mock Start-Sleep
        Mock Install-Module {
            $calls.count++
            if ($calls.count -le $calls.failures) { throw "No match was found for '$Name'" }
        }
    }

    It 'installs once when the gallery answers' {
        & $script -Name Pester -Version 6.3.0

        Should -Invoke Install-Module -Times 1 -Exactly -ParameterFilter { $Name -eq 'Pester' -and $RequiredVersion -eq '6.3.0' }
        Should -Invoke Start-Sleep -Times 0 -Exactly
    }

    It 'tries again when the gallery does not find the module' {
        $calls.failures = 2

        & $script -Name Pester -Version 6.3.0 -WarningAction SilentlyContinue

        Should -Invoke Install-Module -Times 3 -Exactly
        Should -Invoke Start-Sleep -Times 2 -Exactly
    }

    It 'fails when no try works' {
        $calls.failures = 99

        { & $script -Name Pester -Version 6.3.0 -Tries 3 -WarningAction SilentlyContinue } | Should -Throw '*No match was found*'

        Should -Invoke Install-Module -Times 3 -Exactly
    }
}
