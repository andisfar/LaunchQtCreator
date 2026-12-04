$ErrorActionPreference = 'Stop'

$projectPath = $PSScriptRoot
$latestPath = Join-Path $projectPath 'latest'
$releasesPath = Join-Path $projectPath 'Releases'
$tokenPath = Join-Path (Split-Path -Parent $projectPath) '.extensions'
$manifest = Get-Content -LiteralPath (Join-Path $projectPath 'package.json') -Raw | ConvertFrom-Json
$packageName = "$($manifest.name)-$($manifest.version).vsix"

if (-not $manifest.name -or -not $manifest.version -or
    $packageName.IndexOfAny([System.IO.Path]::GetInvalidFileNameChars()) -ge 0) {
    throw 'The extension manifest must contain a valid name and version.'
}

$vsceCommand = Get-Command vsce -ErrorAction SilentlyContinue
$vscePrefix = @()
if (-not $vsceCommand) {
    $vsceCommand = Get-Command node -ErrorAction SilentlyContinue
    $localVsce = Join-Path $projectPath 'node_modules\@vscode\vsce\vsce'
    if (-not $vsceCommand -or -not (Test-Path -LiteralPath $localVsce -PathType Leaf)) {
        throw 'Install Node.js and the project dependencies, or make vsce available on PATH.'
    }
    $vscePrefix = @($localVsce)
}

$originalToken = [Environment]::GetEnvironmentVariable('VSCE_PAT', 'Process')
$token = $originalToken
if ([string]::IsNullOrWhiteSpace($token) -and (Test-Path -LiteralPath $tokenPath -PathType Leaf)) {
    $token = (Get-Content -LiteralPath $tokenPath -Raw).Trim()
}
if ([string]::IsNullOrWhiteSpace($token)) {
    throw "Set VSCE_PAT or provide the publishing token in the parent directory's .extensions file."
}

foreach ($directory in @($latestPath, $releasesPath)) {
    if (-not (Test-Path -LiteralPath $directory -PathType Container)) {
        New-Item -ItemType Directory -Path $directory | Out-Null
    }
}

$previousPackages = @(Get-ChildItem -LiteralPath $latestPath -Filter '*.vsix' -File)
foreach ($package in $previousPackages) {
    if (Test-Path -LiteralPath (Join-Path $releasesPath $package.Name)) {
        throw "Cannot archive $($package.Name): a file with that name already exists in Releases."
    }
}

$temporaryPackage = Join-Path ([System.IO.Path]::GetTempPath()) "launchqtcreator-$([guid]::NewGuid()).vsix"
$published = $false
Push-Location $projectPath
try {
    Write-Host 'Generating package...'
    & $vsceCommand @vscePrefix package --out $temporaryPackage
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $temporaryPackage -PathType Leaf)) {
        throw 'VSIX packaging failed.'
    }

    Write-Host 'Publishing package...'
    [Environment]::SetEnvironmentVariable('VSCE_PAT', $token, 'Process')
    & $vsceCommand @vscePrefix publish --packagePath $temporaryPackage
    if ($LASTEXITCODE -ne 0) {
        throw 'VSIX publishing failed; previous packages have not been moved.'
    }
    $published = $true

    foreach ($package in $previousPackages) {
        Move-Item -LiteralPath $package.FullName -Destination (Join-Path $releasesPath $package.Name)
    }
    Move-Item -LiteralPath $temporaryPackage -Destination (Join-Path $latestPath $packageName)
    Write-Host "Published and saved $packageName to latest."
}
finally {
    [Environment]::SetEnvironmentVariable('VSCE_PAT', $originalToken, 'Process')
    Pop-Location
    if (Test-Path -LiteralPath $temporaryPackage -PathType Leaf) {
        if ($published) {
            Write-Warning "The published package could not be moved to latest; it remains at $temporaryPackage."
        } else {
            Remove-Item -LiteralPath $temporaryPackage
        }
    }
}
