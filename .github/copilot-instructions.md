# Instructions for coding assistants

This repository is `TerraformCloud`, a PowerShell module for the APIs of HCP Terraform and Terraform Enterprise. Read
[CONTRIBUTING.md](../CONTRIBUTING.md) for the workflow and [TESTING.md](../TESTING.md) for the tests before you change anything.

## Where things are

| Path | Content |
|------|---------|
| `src/Public/<Area>/Verb-TfcNoun.ps1` | One exported function per file. The file name is the function name. |
| `src/Private/` | Functions that the module uses itself. They are not exported, so do not use them in examples. |
| `Build-Module.ps1` | Joins all files into `Output/TerraformCloud`. Do not edit or commit `Output`. |
| `Tests/Unit`, `Tests/Integration` | The tests, which run against the built module |
| `docs/FunctionReference.md` | Written by `docs/Update-FunctionReference.ps1` from the help. Do not edit it. |
| `API-COVERAGE-GAP-ANALYSIS.md` | The endpoints that no function calls, and the functions that were removed |

## Rules for functions

- PowerShell 7.0 or later. Use the prefix `Tfc` and an approved verb (`Get-Verb`).
- Send requests with `Invoke-TfcApi`, which adds the server, the token and the error texts. Its `-Uri` is the path after
  `/api/v2`, for example `/workspaces/ws-123`. Escape names in a path with `[uri]::EscapeDataString()`.
- The help is directly above the function: a synopsis, a description, an example, and a text for every parameter.
- Everything that changes something has `SupportsShouldProcess` and sends nothing with `-WhatIf`. Use
  `ConfirmImpact = 'High'` for what cannot be undone.
- A function that reads a list with pages has `-AllPages`.
- An update only sends what the caller gave. Check `$PSBoundParameters.ContainsKey()`, so that `$false` and an empty text
  are sent too.
- Add new parameters at the end, so that calls without parameter names keep working.
- Never write a token or a sensitive value to the output, to an error or to the verbose messages.

## Before a pull request

```powershell
./Build-Module.ps1 -SkipTests
./docs/Update-FunctionReference.ps1
./Tests/Invoke-AllTests.ps1
git checkout -- Output
```

- Add the request of a new or changed function to `Tests/Unit/Requests/Requests.psd1`. Do not call a real organization in a
  test.
- Use a branch from `main` and a [conventional commit](https://www.conventionalcommits.org) title. It becomes the line in the
  changelog.
- Do not change `CHANGELOG.md` or the version: release-please does both.
