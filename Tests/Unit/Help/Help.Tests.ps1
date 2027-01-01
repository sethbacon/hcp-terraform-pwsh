# Get-Help has to find the help of every function in the built module. It finds nothing when another
# comment is directly above the help block.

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
