# Runs every exported function with generated arguments, records the requests that reach
# Invoke-RestMethod/Invoke-WebRequest, and compares them with HashiCorp's API (api-spec.json,
# rebuilt by Update-ApiSpec.ps1, plus the hand-written ApiContract.psd1). No request is sent.

BeforeDiscovery {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $functions = @((Get-Command -Module TerraformCloud -CommandType Function).Name)
}

BeforeAll {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $contract = Import-PowerShellDataFile (Join-Path $PSScriptRoot 'ApiContract.psd1')
    $spec = Get-Content (Join-Path $PSScriptRoot 'api-spec.json') -Raw | ConvertFrom-Json -AsHashtable

    function Get-Argument($Parameter) {
        $name = $Parameter.Name
        $type = $Parameter.ParameterType
        $set = $Parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateSetAttribute] }
        $range = $Parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateRangeAttribute] }
        $text = switch -Regex ($name) {
            { $set } { @($set)[0].ValidValues[0]; break }
            'WorkspaceIds?$' { 'ws-abcdefghijklmnop'; break }
            '^(Output|Destination)' { Join-Path $script:folder 'out'; break }
            '^(?!Policies|Terraform).*(Path|File)$' { Join-Path $script:folder 'input.json'; break }
            'Ur[il]$' { 'https://example.com/hook'; break }
            'Email$' { 'someone@example.com'; break }
            '(At|Since)$' { '2027-01-01T00:00:00Z'; break }
            'StateData|Json' { Get-Content (Join-Path $script:folder 'input.json') -Raw; break }
            default { 'x-' + $name.ToLowerInvariant() }
        }
        switch ($type) {
            ([switch]) { $true; break }
            ([bool]) { $true; break }
            ([System.Nullable[bool]]) { $true; break }
            ([int]) { if ($range) { $range.MinRange } else { 1 }; break }
            ([datetime]) { [datetime]::new(2027, 1, 1, 0, 0, 0, [System.DateTimeKind]::Utc); break }
            ([timespan]) { [timespan]::FromDays(1); break }
            ([hashtable]) { @{ name = 'x' }; break }
            ([hashtable[]]) { , @(@{ name = 'x' }); break }
            ([securestring]) { [System.Net.NetworkCredential]::new('', 'x-secret').SecurePassword; break }
            { $_.IsArray } { if ($set) { , @(@($set)[0].ValidValues) } else { , @($text) }; break }
            default { $text }
        }
    }

    function Get-Call($Command) {
        $parameters = $Command.Parameters
        $common = [System.Management.Automation.Cmdlet]::CommonParameters + [System.Management.Automation.Cmdlet]::OptionalCommonParameters
        foreach ($set in $Command.ParameterSets) {
            $own = @($set.Parameters | Where-Object Name -NotIn $common)
            $mandatory = @($own | Where-Object IsMandatory)
            $optional = @($own | Where-Object { -not $_.IsMandatory })
            # The mandatory parameters alone, with each optional one, and with all of them.
            $choices = @(, @()) + @($optional | ForEach-Object { , @($_) }) + @(, $optional)
            foreach ($choice in $choices) {
                $arguments = @{}
                foreach ($parameter in $mandatory + $choice) {
                    $arguments[$parameter.Name] = Get-Argument $parameters[$parameter.Name]
                }
                if ($parameters.ContainsKey('Confirm')) { $arguments['Confirm'] = $false }
                $arguments
            }
            # A mandatory parameter with a list of values can choose the address, so each value gets a call.
            foreach ($parameter in $mandatory | Where-Object ParameterType -EQ ([string])) {
                $values = @(($parameter.Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateSetAttribute] }).ValidValues)
                foreach ($value in $values | Select-Object -Skip 1) {
                    foreach ($others in $mandatory, $own) {
                        $arguments = @{}
                        foreach ($other in $others) { $arguments[$other.Name] = Get-Argument $parameters[$other.Name] }
                        $arguments[$parameter.Name] = $value
                        if ($parameters.ContainsKey('Confirm')) { $arguments['Confirm'] = $false }
                        $arguments
                    }
                }
            }
        }
    }

    function Find-Endpoint([string]$Method, [string]$Path) {
        $key = "$Method $Path"
        if (-not $script:matched.ContainsKey($key)) {
            $segments = $Path.Split('/').Count
            # The endpoint with the fewest placeholders is the one that a server would choose.
            $script:matched[$key] = $script:endpoints["$Method $segments"] | Where-Object { $key -cmatch $_.pattern } |
                Sort-Object placeholders | Select-Object -First 1
        }
        return $script:matched[$key]
    }

    function ConvertTo-Pattern([string]$Name) {
        # An ID or a name that comes from an argument or an answer, which start with 'x' or 'ws-' in this test,
        # or one of the few fixed names that the API has.
        return '^' + [regex]::Escape($Name).Replace('\{}', '(?:(?:x|ws-)[\w.:-]*|private|public|organizations)') + '$'
    }

    function Compare-Body($Endpoint, [string]$Body) {
        $expected = $Endpoint.details
        if (-not $expected -or -not $expected.ContainsKey('keys') -or -not $Body) { return }
        $sent = $Body | ConvertFrom-Json -AsHashtable -NoEnumerate
        foreach ($key in $sent.Keys | Where-Object { $_ -cnotin $expected.keys }) { "$($Endpoint.name): '$key' is not part of the body" }
        if (-not $expected.data -or -not $sent.ContainsKey('data')) { return }
        $shape = if ($sent.data -is [array]) { 'array' } else { 'object' }
        if ($shape -ne $expected.data) { "$($Endpoint.name): data must be an $($expected.data), not an $shape" }
        foreach ($item in $sent.data) {
            foreach ($part in 'attributes', 'relationships') {
                if (-not $item[$part]) { continue }
                foreach ($key in $item[$part].Keys | Where-Object { $_ -cnotin $expected[$part] }) { "$($Endpoint.name): '$key' is not one of the $part" }
            }
        }
    }

    function Compare-Query($Endpoint, [string]$Query) {
        $expected = if ($Endpoint.details) { $Endpoint.details } else { @{} }
        $sent = [System.Web.HttpUtility]::ParseQueryString($Query)
        foreach ($name in $sent.AllKeys | Where-Object { $_ -cnotin $expected['query'] -and $_ -cnotin $contract.Query[$Endpoint.name] }) { "$($Endpoint.name): '$name' is not one of the query parameters" }
        foreach ($name in $expected['required'] | Where-Object { $_ -and $_ -cnotin $sent.AllKeys }) { "$($Endpoint.name): the query parameter '$name' is missing" }
        if (-not $spec.endpoints.ContainsKey($Endpoint.name)) { return }
        # The service takes a hyphen for an underscore. 'x-include' is the value that Get-Argument makes up.
        foreach ($value in "$($sent['include'])".Split(',') | Where-Object { $_ -and $_ -ne 'x-include' -and $_.Replace('-', '_') -cnotin @($expected['include']).ForEach({ "$_".Replace('-', '_') }) }) {
            "$($Endpoint.name): '$value' cannot be included"
        }
    }

    $script:matched = @{}
    $script:endpoints = @{}
    foreach ($name in @($spec.endpoints.Keys) + @($contract.NotInSpec.Keys)) {
        $verb, $address = $name.Split(' ')
        $details = if ($contract.Bodies.ContainsKey($name)) { $contract.Bodies[$name] } else { $spec.endpoints[$name] }
        $script:endpoints["$verb $($address.Split('/').Count)"] += @([pscustomobject]@{
                name = $name; details = $details; pattern = ConvertTo-Pattern $name; placeholders = $name.Split('{}').Count
            })
    }

    # A stand-in for the server: every answer has the fields that some function reads before its next request.
    # These are functions in the module rather than mocks, because they are called more than a thousand times.
    $script:requests = [System.Collections.Generic.List[object]]::new()
    & (Get-Module TerraformCloud) {
        $script:contractRequests = $args[0]
        function script:Invoke-RestMethod {
            param($Uri, $Method = 'GET', $Body, $ContentType, [switch]$SkipCertificateCheck, [Parameter(ValueFromRemainingArguments)]$Rest)
            $json = if (-not $ContentType) { $Body -as [string] } # a content type of its own means a file, not JSON
            $contractRequests.Add([pscustomobject]@{ function = $null; method = "$Method".ToUpperInvariant(); uri = "$Uri"; body = $json; unchecked = $SkipCertificateCheck.IsPresent })
            [pscustomobject]@{
                data = [pscustomobject]@{
                    id            = 'x-abcdefghijklmnop'
                    attributes    = [pscustomobject]@{
                        name = 'x'; key = 'x-key'; serial = 1; 'log-read-url' = 'https://example.com/log'
                        'hosted-state-download-url' = 'https://example.com/state'
                    }
                    relationships = [pscustomobject]@{
                        organization      = [pscustomobject]@{ data = [pscustomobject]@{ id = 'x-org' } }
                        'default-project' = [pscustomobject]@{ data = [pscustomobject]@{ id = 'prj-abcdefghijklmnop' } }
                        'registry-module' = [pscustomobject]@{ data = [pscustomobject]@{ id = 'x-mod' } }
                    }
                }
            }
        }
        function script:Invoke-WebRequest {
            param($Uri, $Method = 'GET', [switch]$SkipCertificateCheck, [Parameter(ValueFromRemainingArguments)]$Rest)
            $contractRequests.Add([pscustomobject]@{ function = $null; method = "$Method".ToUpperInvariant(); uri = "$Uri"; body = $null; unchecked = $SkipCertificateCheck.IsPresent })
            [pscustomobject]@{ Content = '{}'; StatusCode = 200 }
        }
        function script:Start-Sleep { }
    } $requests

    $script:folder = Join-Path $TestDrive 'contract'
    New-Item $script:folder -ItemType Directory | Out-Null
    Set-Content (Join-Path $script:folder 'input.json') '{"version":4,"serial":1,"lineage":"x"}'
    $savedToken, $savedAddress, $savedSkip, $savedSystem, $savedScim = $env:TFE_TOKEN, $env:TFE_ADDRESS, $env:TFE_SSL_SKIP_VERIFY, $env:TFE_SYSTEM_TOKEN, $env:TFE_SCIM_TOKEN
    $env:TFE_TOKEN = 'test-token-12345'
    $env:TFE_SYSTEM_TOKEN = 'system-token-12345'
    $env:TFE_SCIM_TOKEN = 'scim-token-12345'

    # A server of its own and its certificate setting, which each call must find out again.
    $script:api = 'https://tfe.example.com'
    $env:TFE_ADDRESS = $api
    $env:TFE_SSL_SKIP_VERIFY = 'true'
    function Reset-Connection {
        & (Get-Module TerraformCloud) { $script:TfcApiBaseUri = $null; $script:PSDefaultParameterValues = @{} }
    }

    $script:problems = @{}
    foreach ($command in Get-Command -Module TerraformCloud -CommandType Function) {
        $first = $requests.Count
        foreach ($arguments in Get-Call $command) {
            Reset-Connection
            # Some combinations are refused by the function itself; a later test checks that each function sent something.
            try { & $command @arguments -ErrorAction Stop -WarningAction SilentlyContinue 6>$null | Out-Null }
            catch {
                # A function that calls another one with a parameter it does not have, or calls one that does not exist.
                if ("$_" -match 'parameter cannot be found|is not recognized as') { $problems[$command.Name] = @("$_") }
            }
        }
        for ($i = $first; $i -lt $requests.Count; $i++) { $requests[$i].function = $command.Name }
    }

    foreach ($request in $requests | Where-Object { $_.uri.StartsWith($api) }) {
        $path, $query = ($request.uri.Substring($api.Length) -replace '^/api/v2(?=/)').Split('?', 2)
        $endpoint = Find-Endpoint $request.method $path
        $differences = if ($endpoint) { @(Compare-Query $endpoint $query) + @(Compare-Body $endpoint $request.body) } else { "$($request.method) $path is not an endpoint" }
        foreach ($problem in $differences) {
            if ($problem -cnotin $problems[$request.function]) { $problems[$request.function] += @($problem) }
        }
    }
    foreach ($request in $requests | Where-Object { $_.uri -notlike 'https://*' }) {
        $problems[$request.function] += @("'$($request.uri)' is not a complete address")
    }
    # The other addresses are those that Get-Argument and the stand-in for the server give to the functions.
    # The system API has a port of its own on the same server.
    foreach ($request in $requests | Where-Object { -not $_.uri.StartsWith("$api/") -and -not $_.uri.StartsWith("${api}:8443/api/v1/") -and $_.uri -notlike 'https://example.com/*' }) {
        $problems[$request.function] += @("'$($request.uri)' is not on the server of TFE_ADDRESS")
    }
    foreach ($name in ($requests | Where-Object { -not $_.unchecked }).function | Sort-Object -Unique) {
        $problems[$name] += @('sends a request without calling Initialize-TfcServer')
    }

    # The same calls with -WhatIf, of which only the reading requests may go out.
    $script:changes = @{}
    $first = $requests.Count
    foreach ($command in Get-Command -Module TerraformCloud -CommandType Function | Where-Object { $_.Parameters.ContainsKey('WhatIf') }) {
        foreach ($arguments in Get-Call $command) {
            $sent = $requests.Count
            try { & $command @arguments -WhatIf -ErrorAction Stop -WarningAction SilentlyContinue 6>$null | Out-Null } catch { Write-Verbose "$_" }
            if ($requests.Count -gt $sent -and $requests[$sent..($requests.Count - 1)].method -ne 'GET') { $changes[$command.Name] = $arguments.Keys -join ', ' }
        }
    }
    $requests.RemoveRange($first, $requests.Count - $first)
}

AfterAll {
    $env:TFE_TOKEN, $env:TFE_ADDRESS, $env:TFE_SSL_SKIP_VERIFY, $env:TFE_SYSTEM_TOKEN, $env:TFE_SCIM_TOKEN = $savedToken, $savedAddress, $savedSkip, $savedSystem, $savedScim
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Requests match the HCP Terraform API' {
    It '<_>' -ForEach $functions {
        $problems[$_] | Should -BeNullOrEmpty
    }
}

Describe 'Lists' {
    It 'every function that reads a list with pages can return more than the first one' {
        $paged = @($endpoints.Values | ForEach-Object { $_ } | Where-Object { $_.name -like 'GET *' -and 'page[number]' -cin @($spec.endpoints[$_.name].query) + @($contract.Query[$_.name]) }).name
        $paged.Count | Should -BeGreaterThan 100
        $readers = @($requests | Where-Object { $_.function -match '^(Get|Find)-' -and $matched["$($_.method) $(($_.uri.Substring($api.Length) -replace '^/api/v2(?=/)').Split('?')[0])"].name -cin $paged }).function | Sort-Object -Unique
        $readers | Where-Object { -not ((Get-Command $_).Parameters.Keys -match '^(AllPages|PageNumber)$') } | Should -Be $contract.NoPages
    }
}

Describe 'WhatIf' {
    It 'every function that sends more than reading requests has -WhatIf' {
        $changing = @(($requests | Where-Object method -NE 'GET').function | Sort-Object -Unique)
        $changing.Count | Should -BeGreaterThan 200
        # Test-TfcAdminSAMLCertificate sends a certificate only to have it checked.
        $changing | Where-Object { -not (Get-Command $_).Parameters.ContainsKey('WhatIf') } | Should -Be 'Test-TfcAdminSAMLCertificate'
    }

    It 'no function changes anything with -WhatIf' {
        @($changes.Keys | Sort-Object | ForEach-Object { "$_ ($($changes[$_]))" }) | Should -BeNullOrEmpty
    }
}

Describe 'The contract data is up to date' {
    It 'the specification was read' {
        $spec.endpoints.Count | Should -BeGreaterThan 500
    }

    It 'every function sends a request' {
        $silent = @((Get-Command -Module TerraformCloud -CommandType Function).Name | Where-Object { $_ -cnotin $requests.function })
        $silent | Should -Be $contract.NoRequest
    }

    It 'every endpoint in NotInSpec is used and is missing from the specification' {
        $used = @($matched.Values.name)
        @($contract.NotInSpec.Keys | Where-Object { $_ -cnotin $used -or $spec.endpoints.ContainsKey($_) }) | Should -BeNullOrEmpty
    }
}
