# Install the same SDK as the other platform jobs without assuming MSYS unzip exists.
[CmdletBinding()]
param (
    [Parameter(Mandatory)]
    [ValidatePattern('^\d+\.\d+\.\d+$')]
    [string] $Version
)
$ErrorActionPreference = 'Stop'
$releaseBase = 'https://storage.googleapis.com/flutter_infra_release/releases'
$archivePath = "stable/windows/flutter_windows_${Version}-stable.zip"
$manifest = Invoke-RestMethod -Uri "$releaseBase/releases_windows.json" -TimeoutSec 60
$releases = @($manifest.releases | Where-Object {
    $_.channel -eq 'stable' -and $_.version -eq $Version -and
    $_.archive -eq $archivePath -and $_.dart_sdk_arch -in @('x64', $null)
})
if ($releases.Count -ne 1 -or $releases[0].sha256 -notmatch '^[0-9a-fA-F]{64}$') {
    throw "No unique, checksummed Flutter Windows x64 stable SDK for $Version."
}
$expected = $releases[0].sha256
$work = Join-Path $env:RUNNER_TEMP ("supercalc-flutter-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$archive = Join-Path $work 'flutter.zip'
try {
    $curlArgs = @('--fail', '--location', '--silent', '--show-error', '--proto', '=https',
        '--proto-redir', '=https', '--connect-timeout', '20', '--retry', '4',
        '--output', $archive, "$releaseBase/$archivePath")
    & curl.exe @curlArgs
    if ($LASTEXITCODE -ne 0) { throw "Flutter SDK download failed (exit code $LASTEXITCODE)." }
    if ((Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash -ne $expected) {
        throw 'Flutter SDK SHA-256 does not match the official release manifest.'
    }

    & "$env:SystemRoot/System32/tar.exe" -xf $archive -C $work
    if ($LASTEXITCODE -ne 0) { throw "Windows could not unpack the Flutter SDK (exit code $LASTEXITCODE)." }
    $flutterRoot = Join-Path $work 'flutter'
    $bin = Join-Path $flutterRoot 'bin'
    if (-not (Test-Path -LiteralPath (Join-Path $bin 'flutter.bat') -PathType Leaf)) {
        throw 'The extracted archive does not contain flutter/bin/flutter.bat.'
    }

    Add-Content -LiteralPath $env:GITHUB_PATH -Value $bin -Encoding utf8
    Add-Content -LiteralPath $env:GITHUB_ENV -Value "FLUTTER_ROOT=$flutterRoot" -Encoding utf8
} finally {
    if (Test-Path -LiteralPath $archive) { Remove-Item -LiteralPath $archive -Force }
}
