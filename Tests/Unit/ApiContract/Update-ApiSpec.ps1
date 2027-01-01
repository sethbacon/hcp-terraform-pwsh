<#
.SYNOPSIS
    Rebuilds api-spec.json from HashiCorp's OpenAPI specification
.DESCRIPTION
    Reduces the specification of the HCP Terraform API to what ApiContract.Tests.ps1 compares: every
    method and path, its query parameters and, where a request has a body, the names of its attributes
    and relationships.
    Run it when HashiCorp publishes a new specification, then run the tests in this folder.
.PARAMETER SpecPath
    A local copy of the specification. Without it, the script downloads the current one.
.EXAMPLE
    ./Tests/Unit/ApiContract/Update-ApiSpec.ps1
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string]$SpecPath
)

$source = 'https://raw.githubusercontent.com/hashicorp/go-tfe/main/v2/openapi/spec.json'
$json = if ($SpecPath) { Get-Content $SpecPath -Raw } else { (Invoke-WebRequest -Uri $source).Content }
$spec = $json | ConvertFrom-Json -AsHashtable

# Follows $ref and merges allOf/oneOf/anyOf, so that a schema shows all of its properties.
function Resolve-Schema($Schema) {
    while ($Schema -and $Schema.ContainsKey('$ref')) {
        $target = $spec
        foreach ($part in $Schema['$ref'].Split('/')[1..99]) { $target = $target[$part.Replace('~1', '/')] }
        $Schema = $target
    }
    if (-not $Schema) { return @{ properties = @{} } }
    $properties = @{}
    $items = $Schema['items']
    foreach ($keyword in 'allOf', 'oneOf', 'anyOf') {
        foreach ($part in $Schema[$keyword]) {
            $resolved = Resolve-Schema $part
            foreach ($name in $resolved.properties.Keys) { $properties[$name] = $resolved.properties[$name] }
            if (-not $items) { $items = $resolved.items }
        }
    }
    if ($Schema['properties'] -is [hashtable]) {
        foreach ($name in $Schema.properties.Keys) { $properties[$name] = $Schema.properties[$name] }
    }
    return @{ properties = $properties; items = $items; readOnly = $Schema['readOnly'] }
}

function Get-WritableName($Schema) {
    $properties = (Resolve-Schema $Schema).properties
    return , @($properties.Keys | Where-Object { -not (Resolve-Schema $properties[$_]).readOnly } | Sort-Object)
}

$endpoints = foreach ($path in $spec.paths.Keys) {
    foreach ($method in 'get', 'post', 'put', 'patch', 'delete') {
        $operation = $spec.paths[$path][$method]
        if (-not $operation) { continue }
        $details = [ordered]@{}
        $query = @(@($spec.paths[$path]['parameters']) + @($operation['parameters']) | Where-Object { $_ } | ForEach-Object {
                if ($_['$ref']) { $spec.components.parameters[$_['$ref'].Split('/')[-1]] } else { $_ }
            } | Where-Object { $_.in -eq 'query' -and $_.name -notlike 'fields`[*' })
        if ($query) { $details['query'] = @($query.name | Sort-Object) }
        if ($query | Where-Object { $_['required'] }) { $details['required'] = @(($query | Where-Object { $_['required'] }).name | Sort-Object) }
        $include = $query | Where-Object name -EQ 'include'
        if ($include) { $details['include'] = @($include.schema.items.enum | Sort-Object) }
        $request = $operation['requestBody']
        if ($request -and $request['$ref']) { $request = $spec.components.requestBodies[$request['$ref'].Split('/')[-1]] }
        $content = if ($request) { @($request.content.Values)[0] }
        if ($content -and $content['schema']) {
            $schema = Resolve-Schema $content.schema
            $details['keys'] = Get-WritableName $content.schema
            if ($schema.properties.ContainsKey('data')) {
                $data = Resolve-Schema $schema.properties.data
                $details['data'] = if ($data.items) { 'array' } else { 'object' }
                if ($data.items) { $data = Resolve-Schema $data.items }
                foreach ($part in 'attributes', 'relationships') {
                    if ($data.properties.ContainsKey($part)) { $details[$part] = Get-WritableName $data.properties[$part] }
                }
            }
        }
        [pscustomobject]@{ name = '{0} {1}' -f $method.ToUpper(), ($path -replace '\{[^}]+\}', '{}'); details = if ($details.Count) { $details } }
    }
}

# One endpoint per line, so that a new specification gives a readable diff.
$lines = $endpoints | Sort-Object { $_.name.Split(' ')[1] }, name -Culture '' -CaseSensitive |
    ForEach-Object { '    {0}: {1}' -f (ConvertTo-Json $_.name), (ConvertTo-Json $_.details -Compress -Depth 5) }
$header = [ordered]@{ source = $source; version = $spec.info.version } | ConvertTo-Json -Compress
$text = "{`n  `"about`": $header,`n  `"endpoints`": {`n$($lines -join ",`n")`n  }`n}`n"
[System.IO.File]::WriteAllText((Join-Path $PSScriptRoot 'api-spec.json'), $text)
Write-Output "Wrote $(@($endpoints).Count) endpoints"
