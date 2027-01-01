# Get-Help has to find the help of every function in the built module. It finds nothing when another
# comment is directly above the help block. The README and docs/FunctionReference.md have to list every function.

BeforeDiscovery {
    $module = Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud'
    $exported = (Import-PowerShellDataFile (Join-Path $module 'TerraformCloud.psd1')).FunctionsToExport
    # GetHelpContent finds the same help as Get-Help, which needs 40 seconds for all functions. The
    # dictionary keeps the parsed module, which is otherwise read again for every function.
    $tokens = [System.Collections.Generic.Dictionary[System.Management.Automation.Language.Ast, System.Management.Automation.Language.Token[]]]::new()
    $functions = [System.Management.Automation.Language.Parser]::ParseFile((Join-Path $module 'TerraformCloud.psm1'), [ref]$null, [ref]$null).FindAll(
        { $args[0] -is [System.Management.Automation.Language.FunctionDefinitionAst] -and $args[0].Name -in $exported }, $false
    ) | ForEach-Object {
        @{ name = $_.Name; help = $_.GetHelpContent($tokens); parameters = @($_.Body.ParamBlock.Parameters.Name.VariablePath.UserPath) }
    }
}

Describe 'Help' {
    It '<name> has a synopsis, a description, an example and a text for every parameter' -ForEach $functions {
        $help | Should -Not -BeNullOrEmpty
        $help.Synopsis | Should -Not -BeNullOrEmpty
        $help.Description | Should -Not -BeNullOrEmpty
        $help.Examples | Should -Not -BeNullOrEmpty
        $parameters | Where-Object { $_ -and -not $help.Parameters[$_.ToUpperInvariant()] } | Should -BeNullOrEmpty
    }

    It 'is checked for every exported function' -ForEach @{ functions = $functions; exported = $exported } {
        $functions.Count | Should -Be $exported.Count
    }

    It 'Get-Help shows it' {
        Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
        (Get-Help Get-TfcWorkspace -Full).examples | Should -Not -BeNullOrEmpty
    }
}

Describe 'Documentation' -ForEach @{ exported = $exported } {
    BeforeAll {
        $root = Join-Path $PSScriptRoot '..' '..' '..'
        $readme = [System.IO.File]::ReadAllText((Join-Path $root 'README.md'))
        $sections = @($readme -split '(?m)^## ' | Where-Object { $_ -match '^Available Functions' }) -split '(?m)^### ' | Select-Object -Skip 1 | ForEach-Object {
            [pscustomobject]@{ title = ($_ -split '\r?\n')[0]; names = @([regex]::Matches($_, '`(\w+-Tfc\w+)`') | ForEach-Object { $_.Groups[1].Value }) }
        }
    }

    It 'the README lists every function and no other' {
        Compare-Object $exported @($sections.names | Select-Object -Unique) | ForEach-Object InputObject | Should -BeNullOrEmpty
    }

    It 'the README has the right number of functions' {
        $sections | Where-Object { $_.title -notmatch "\($($_.names.Count)\)$" } | ForEach-Object { "$($_.title) lists $($_.names.Count)" } | Should -BeNullOrEmpty
        [regex]::Matches($readme, '\*\*(\d+) exported functions\*\*') | ForEach-Object { $_.Groups[1].Value } | Should -Be @("$($exported.Count)", "$($exported.Count)")
    }

    It 'FunctionReference.md is what docs/Update-FunctionReference.ps1 writes' {
        & (Join-Path $root 'docs' 'Update-FunctionReference.ps1') -Path (Join-Path $TestDrive 'reference.md')
        $current, $expected = (Join-Path $root 'docs' 'FunctionReference.md'), (Join-Path $TestDrive 'reference.md') | ForEach-Object { [System.IO.File]::ReadAllText($_) -replace "`r`n", "`n" }
        $current -ceq $expected | Should -BeTrue -Because 'the reference is written from the help: run docs/Update-FunctionReference.ps1'
    }
}
