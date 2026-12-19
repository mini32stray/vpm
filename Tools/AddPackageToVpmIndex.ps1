#requires -Version 7.3
param([Parameter(Mandatory)][string]$ZipFile)

$ErrorActionPreference = 'Stop'
$path = (Resolve-Path -LiteralPath $ZipFile).Path
$indexPath = Join-Path $PSScriptRoot '../docs/index.json'
$index = Get-Content -LiteralPath $indexPath -Raw | ConvertFrom-Json -AsHashtable

$zip = [IO.Compression.ZipFile]::OpenRead($path)
try {
    $reader = [IO.StreamReader]::new($zip.GetEntry('package.json').Open())
    try {
        $manifest = $reader.ReadToEnd() | ConvertFrom-Json -AsHashtable
    }
    finally {
        $reader.Dispose()
    }
}
finally {
    $zip.Dispose()
}

$name = $manifest.name
$version = $manifest.version
if (!$name -or !$version -or !$manifest.url -or $manifest.url.Split('/')[-1] -cne (Split-Path -Leaf $path)) {
    throw 'Check package.json and the ZIP filename.'
}
if (!$index.packages.Contains($name)) {
    $index.packages[$name] = @{ versions = [ordered]@{} }
}
$versions = $index.packages[$name].versions
if ($versions.Contains($version)) {
    throw "Already listed: $name $version"
}
$manifest.zipSHA256 = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
$versions[$version] = $manifest
$index | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath $indexPath -Encoding utf8NoBOM
Write-Output "Added $name $version"
