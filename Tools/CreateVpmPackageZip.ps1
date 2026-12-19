#requires -Version 7.3
param([Parameter(Mandatory)][string]$PackageDirectory)

$ErrorActionPreference = 'Stop'
$baseUrl = 'https://github.com/mini32stray/vpm/releases/download'
$source = (Resolve-Path -LiteralPath $PackageDirectory).Path
$manifest = Get-Content -LiteralPath (Join-Path $source 'package.json') -Raw | ConvertFrom-Json -AsHashtable
$name = $manifest.name
$version = $manifest.version

if ($version -cnotmatch '^\d+\.\d+\.\d+$') {
    throw "Expected a release version (x.y.z): $version"
}
if ($name -ceq 'io.github.mini32stray.straybone') {
    $tag = "straybone-v$version"
    foreach ($dll in 'Runtime/StrayBone.Runtime.dll', 'Editor/StrayBone.Editor.dll', 'Runtime/Plugins/x86_64/StrayBoneNative.dll') {
        if (!(Test-Path -LiteralPath (Join-Path $source $dll) -PathType Leaf)) {
            throw "Use Distribution/StrayBone after CopyDllsToDistribution.ps1. Missing $dll"
        }
    }
}
elseif ($name -cmatch '^io\.github\.mini32stray\.strex-exporter(\.vrchat|\.vrm)?$') {
    $tag = "strex-exporter-v$version"
}
else {
    throw "Unknown package: $name"
}

$file = "$name-$version.zip"
$destination = Join-Path (Split-Path -Parent $PSScriptRoot) $file
$manifest.url = "$baseUrl/$tag/$file"
$temp = Join-Path ([IO.Path]::GetTempPath()) ([IO.Path]::GetRandomFileName())
try {
    [IO.Compression.ZipFile]::CreateFromDirectory($source, $temp)
    $zip = [IO.Compression.ZipFile]::Open($temp, 'Update')
    try {
        $zip.GetEntry('package.json').Delete()
        $writer = [IO.StreamWriter]::new($zip.CreateEntry('package.json').Open())
        try {
            $writer.WriteLine(($manifest | ConvertTo-Json -Depth 32))
        }
        finally {
            $writer.Dispose()
        }
    }
    finally {
        $zip.Dispose()
    }
    Move-Item -LiteralPath $temp -Destination $destination -Force
}
finally {
    if (Test-Path -LiteralPath $temp) {
        Remove-Item -LiteralPath $temp
    }
}
Write-Output $destination
