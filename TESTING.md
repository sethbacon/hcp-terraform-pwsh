# Testing

The tests use [Pester](https://pester.dev) 5 or later and need PowerShell 7. They run against the built module, so build it
first. They need no token and no network: the answers of the API are part of the tests.

```powershell
./Build-Module.ps1 -SkipTests
./Tests/Invoke-AllTests.ps1
```

If `TFE_TOKEN` is set, or you have signed in with `terraform login`, set `$env:TFE_TOKEN = 'dummy'` first. Then a test that
is not finished yet cannot reach your organizations.

## Run a part of the tests

```powershell
# One function at a time, and the checks of the whole module
./Tests/Invoke-AllTests.ps1 -TestType Unit

# Several functions in a row
./Tests/Invoke-AllTests.ps1 -TestType Integration

# One folder of Tests/Unit
./Tests/Invoke-AllTests.ps1 -TestType Category -Category Workspaces

# With the code coverage
./Tests/Invoke-AllTests.ps1 -TestType Unit -Coverage

# One file
Invoke-Pester ./Tests/Unit/Requests/Requests.Tests.ps1
```

The results are written to `TestResults`, or to the folder that you give with `-OutputPath`.

## What the tests check

| Folder | What it checks |
|--------|----------------|
| `Tests/Unit/ApiContract` | Runs every function and compares its requests with HashiCorp's OpenAPI specification, which is in `api-spec.json`. Also checks that lists can return all pages and that `-WhatIf` changes nothing. |
| `Tests/Unit/Requests` | `Requests.psd1` has calls of functions and the exact requests that they have to send. The other files check pages and uploads. |
| `Tests/Unit/Connection` | Which server a request goes to, which token it gets, and that secrets are not shown. |
| `Tests/Unit/Help` | Every function has complete help, and `README.md` and `docs/FunctionReference.md` list every function. |
| `Tests/Unit/Workflow` | The script that installs modules in GitHub Actions. |
| `Tests/Unit/<Area>` | The parameters and results of the functions in `src/Public/<Area>`. |
| `Tests/Integration` | Workflows with several functions, for example to create a workspace, change it and delete it. |

[CONTRIBUTING.md](CONTRIBUTING.md#adding-a-new-function) describes what to add for a new function.

## Try the module in a real organization

No test does this. To try a change yourself, use an organization that has nothing in it that you need, and a token that can
only reach that organization. `./Setup-TestOrg.ps1` explains how to create both, and
`./Setup-TestOrg.ps1 -SetupMode validate -TestOrgName "my-test-org"` checks them.

## Checks in GitHub Actions

Every pull request runs the unit tests on Ubuntu, Windows and macOS, the integration tests on Ubuntu, and PSScriptAnalyzer
on the built module.

## Old scripts

`Test-TerraformCloudModule.ps1`, the other scripts directly in `Tests` except `Invoke-AllTests.ps1`, and the three files
`DebugTest.Tests.ps1`, `DebugTest2.Tests.ps1` and `MockTest.Tests.ps1` are from before these tests. Nothing runs them, and
they are not maintained.
