<#
.SYNOPSIS
    Writes FunctionReference.md from the help of the functions in src/Public.
.PARAMETER Path
    The file to write.
.EXAMPLE
    ./docs/Update-FunctionReference.ps1
#>
[CmdletBinding()]
param(
    [string]$Path = (Join-Path $PSScriptRoot 'FunctionReference.md')
)

$ErrorActionPreference = 'Stop'

$sections = [System.Collections.Generic.SortedDictionary[string, string]]::new([System.StringComparer]::OrdinalIgnoreCase)
foreach ($file in Get-ChildItem (Join-Path $PSScriptRoot '../src/Public') -Filter '*.ps1' -Recurse) {
    $ast = [System.Management.Automation.Language.Parser]::ParseInput([System.IO.File]::ReadAllText($file.FullName), [ref]$null, [ref]$null)
    $function = $ast.Find({ $args[0] -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)
    $help = $function.GetHelpContent()

    $lines = @("## $($function.Name)", '', "**Synopsis:** $($help.Synopsis.Trim())", '', "**Description:** $($help.Description.Trim())", '')
    $parameters = @($function.Body.ParamBlock.Parameters | Where-Object { $_ })
    if ($parameters) {
        $lines += '**Parameters:**', ''
        foreach ($parameter in $parameters) {
            $name = $parameter.Name.VariablePath.UserPath
            $type = $parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.Language.TypeConstraintAst] } | Select-Object -First 1
            $lines += "- **$name** ($($type.TypeName.FullName)): $($help.Parameters[$name.ToUpperInvariant()].Trim() -replace '\s*\r?\n\s*', ' ')"
        }
        $lines += ''
    }
    $lines += '**Examples:**', ''
    foreach ($example in $help.Examples) { $lines += '```powershell', $example.Trim(), '```', '' }
    $sections[$function.Name] = ($lines + '---' -join "`n") -replace "`r`n", "`n"
}

$text = @"
# HCP Terraform PowerShell Module - Function Reference

This document describes the $($sections.Count) public functions of the HCP Terraform PowerShell module. ``docs/Update-FunctionReference.ps1`` writes it from the help in the source files: change the help there and run the script.

---

$($sections.Values -join "`n`n")

"@ -replace "`r`n", "`n"
[System.IO.File]::WriteAllText($Path, $text)
