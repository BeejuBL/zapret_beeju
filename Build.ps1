#Requires -Version 7.2
[CmdletBinding()]
param([string]$OutputPath = (Join-Path $PSScriptRoot 'dist'))

$ErrorActionPreference = 'Stop'
$base = 'Zapret-Games-2.0.0'
$upstream = 'zapret-discord-youtube-2.0.0'
$url = "https://github.com/Flowseal/zapret-discord-youtube/releases/download/2.0.0/$upstream.zip"
$expected = 'd684dd566ff286a4c4fc5615e06455058859f01e98142e2853468a9509ac3d70'
$files = @('lists/list-exclude-user.txt', 'lists/list-general-user.txt')
$stamp = [DateTimeOffset]::Parse('2026-12-19T20:42:02+03:00')

function Add-ProjectFile($zip, $target, $source) {
    $file = Join-Path $PSScriptRoot $source
    $entry = $zip.CreateEntry($target)
    $entry.LastWriteTime = $stamp
    $entry.ExternalAttributes = 0
    $dst = $entry.Open()
    try {
        $encoding = if ($source.StartsWith('lists/')) { [Text.Encoding]::ASCII } else { [Text.UTF8Encoding]::new($true) }
        $writer = [IO.StreamWriter]::new($dst, $encoding)
        try {
            $writer.WriteLine([IO.File]::ReadAllText($file).TrimEnd([char[]]@(13,10)))
        } finally { $writer.Dispose() }
    } finally { $dst.Dispose() }
}

$client = [Net.Http.HttpClient]::new()
$client.Timeout = [TimeSpan]::FromSeconds(45)
try {
    foreach ($attempt in 1..3) {
        try {
            $source = $client.GetByteArrayAsync($url).GetAwaiter().GetResult()
            break
        } catch {
            if ($attempt -eq 3) { throw }
            Start-Sleep -Seconds 2
        }
    }
} finally {
    $client.Dispose()
}
if ([Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($source)) -ne $expected) {
    throw 'Unexpected upstream SHA-256'
}

$OutputPath = [IO.Path]::GetFullPath($OutputPath, $PWD.Path)
[void][IO.Directory]::CreateDirectory($OutputPath)
$inputZip = [IO.Compression.ZipArchive]::new([IO.MemoryStream]::new($source))
$checksums = @()
try {
    foreach ($listsOnly in $true, $false) {
        $prefix = if ($listsOnly) { "$base-Lists" } else { $base }
        $dest = Join-Path $OutputPath "$prefix.zip"
        $zip = [IO.Compression.ZipFile]::Open($dest, [IO.Compression.ZipArchiveMode]::Create)
        try {
            if ($listsOnly) {
                Add-ProjectFile $zip "$prefix/00-START.txt" 'docs/lists.txt'
            } else {
                foreach ($entry in $inputZip.Entries) {
                    if (!$entry.Name) { continue }
                    if (!$entry.FullName.StartsWith("$upstream/")) { throw 'Unexpected archive layout' }
                    $path = $entry.FullName.Substring($upstream.Length + 1)
                    $copy = $zip.CreateEntry("$prefix/$path")
                    $copy.LastWriteTime = $entry.LastWriteTime
                    $copy.ExternalAttributes = 0
                    $src = $entry.Open()
                    $dst = $copy.Open()
                    try { $src.CopyTo($dst) } finally { $src.Dispose(); $dst.Dispose() }
                }
                Add-ProjectFile $zip "$prefix/LICENSE.txt" 'LICENSE.txt'
                Add-ProjectFile $zip "$prefix/00-START.txt" 'docs/full.txt'
                Add-ProjectFile $zip "$prefix/lists/ipset-exclude-user.txt" 'lists/ipset-exclude-user.txt'
            }
            foreach ($path in $files) { Add-ProjectFile $zip "$prefix/$path" $path }
        } finally {
            $zip.Dispose()
        }
        $checksums += (Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash + "  $prefix.zip"
    }
} finally {
    $inputZip.Dispose()
}
$checksums | Set-Content -LiteralPath (Join-Path $OutputPath 'SHA256.txt') -Encoding ascii
$checksums
