$ErrorActionPreference = 'Stop'
$repository = Split-Path -Parent $PSScriptRoot
$root = Join-Path ([System.IO.Path]::GetTempPath()) "launchqtcreator-vsce-tests-$([guid]::NewGuid())"
$originalToken = [Environment]::GetEnvironmentVariable('VSCE_PAT', 'Process')
New-Item -ItemType Directory -Path $root | Out-Null
Set-Content -LiteralPath (Join-Path $root '.extensions') -Value 'test-file-token'

function New-TestProject([string]$name) {
    $project = Join-Path $root $name
    New-Item -ItemType Directory -Path $project | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $project 'latest') | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $project 'Releases') | Out-Null
    Copy-Item -LiteralPath (Join-Path $repository 'update-vsix.ps1') -Destination $project
    Set-Content -LiteralPath (Join-Path $project 'package.json') -Value '{"name":"example","version":"0.2.5"}'
    Set-Content -LiteralPath (Join-Path $project 'latest\old release.vsix') -Value 'old'
    Set-Content -LiteralPath (Join-Path $project 'latest\notes.txt') -Value 'keep'
    return $project
}

$global:vsceTestCalls = @()
$global:vsceTestMode = 'success'
$global:vsceTestTemporary = $null
$global:vsceTestExpectedToken = 'test-file-token'
function vsce {
    $global:vsceTestCalls += $args[0]
    if ($args[0] -eq 'package') {
        if ($args[1] -ne '--out') { throw 'Missing package output argument.' }
        $global:vsceTestTemporary = $args[2]
        Set-Content -LiteralPath $global:vsceTestTemporary -Value 'new'
        $global:LASTEXITCODE = if ($global:vsceTestMode -eq 'package-failure') { 1 } else { 0 }
    } elseif ($args[0] -eq 'publish') {
        if ($args[1] -ne '--packagePath' -or $args[2] -ne $global:vsceTestTemporary) {
            throw 'The packaged VSIX was not passed to publish.'
        }
        if ($env:VSCE_PAT -ne $global:vsceTestExpectedToken) { throw 'Incorrect publishing token.' }
        $global:LASTEXITCODE = if ($global:vsceTestMode -eq 'publish-failure') { 1 } else { 0 }
    } else {
        throw 'Unexpected vsce command.'
    }
}

function Assert([bool]$condition, [string]$message) {
    if (-not $condition) { throw $message }
}

try {
    [Environment]::SetEnvironmentVariable('VSCE_PAT', $null, 'Process')
    $project = New-TestProject 'success project'
    & (Join-Path $project 'update-vsix.ps1')
    Assert (($global:vsceTestCalls -join ',') -eq 'package,publish') 'Expected package and publish.'
    Assert (Test-Path -LiteralPath (Join-Path $project 'Releases\old release.vsix')) 'Old package not archived.'
    Assert (Test-Path -LiteralPath (Join-Path $project 'latest\example-0.2.5.vsix')) 'New package not saved.'
    Assert (Test-Path -LiteralPath (Join-Path $project 'latest\notes.txt')) 'Non-VSIX file was changed.'
    Assert (-not (Test-Path -LiteralPath $global:vsceTestTemporary)) 'Temporary package remains.'
    Assert ([string]::IsNullOrEmpty($env:VSCE_PAT)) 'Token environment was not restored.'
    Write-Output 'PASS: package, publish, and archive'

    $global:vsceTestCalls = @()
    $global:vsceTestMode = 'publish-failure'
    $project = New-TestProject 'publish failure'
    try { & (Join-Path $project 'update-vsix.ps1'); throw 'Expected publish failure.' }
    catch { if ($_.Exception.Message -notlike 'VSIX publishing failed*') { throw } }
    Assert (Test-Path -LiteralPath (Join-Path $project 'latest\old release.vsix')) 'Publish failure moved old package.'
    Assert (-not (Test-Path -LiteralPath $global:vsceTestTemporary)) 'Failed publish left a temporary package.'
    Write-Output 'PASS: publish failure preserves existing packages'

    $global:vsceTestCalls = @()
    $global:vsceTestMode = 'package-failure'
    $project = New-TestProject 'package failure'
    try { & (Join-Path $project 'update-vsix.ps1'); throw 'Expected package failure.' }
    catch { if ($_.Exception.Message -notlike 'VSIX packaging failed*') { throw } }
    Assert (($global:vsceTestCalls -join ',') -eq 'package') 'Publishing ran after a packaging failure.'
    Assert (Test-Path -LiteralPath (Join-Path $project 'latest\old release.vsix')) 'Package failure moved old package.'
    Assert (-not (Test-Path -LiteralPath $global:vsceTestTemporary)) 'Failed package left a temporary file.'
    Write-Output 'PASS: packaging failure stops publication'

    $global:vsceTestCalls = @()
    $global:vsceTestMode = 'success'
    $project = New-TestProject 'archive collision'
    Set-Content -LiteralPath (Join-Path $project 'Releases\old release.vsix') -Value 'existing'
    try { & (Join-Path $project 'update-vsix.ps1'); throw 'Expected archive collision.' }
    catch { if ($_.Exception.Message -notlike 'Cannot archive*') { throw } }
    Assert ($global:vsceTestCalls.Count -eq 0) 'vsce ran despite an archive collision.'
    Assert ((Get-Content -Raw (Join-Path $project 'Releases\old release.vsix')).Trim() -eq 'existing') 'Archive was overwritten.'
    Write-Output 'PASS: archive collisions are rejected'

    $global:vsceTestCalls = @()
    $global:vsceTestExpectedToken = 'test-env-token'
    [Environment]::SetEnvironmentVariable('VSCE_PAT', 'test-env-token', 'Process')
    $project = New-TestProject 'environment token'
    & (Join-Path $project 'update-vsix.ps1')
    Assert ($env:VSCE_PAT -eq 'test-env-token') 'Existing token environment was changed.'
    Write-Output 'PASS: environment token takes precedence and is restored'

    $global:vsceTestCalls = @()
    [Environment]::SetEnvironmentVariable('VSCE_PAT', $null, 'Process')
    Remove-Item -LiteralPath (Join-Path $root '.extensions')
    $project = New-TestProject 'missing token'
    try { & (Join-Path $project 'update-vsix.ps1'); throw 'Expected missing token failure.' }
    catch { if ($_.Exception.Message -notlike 'Set VSCE_PAT*') { throw } }
    Assert ($global:vsceTestCalls.Count -eq 0) 'vsce ran without a publishing token.'
    Write-Output 'PASS: missing token stops publication'

    $project = New-TestProject 'local vsce'
    $localVsceDirectory = Join-Path $project 'node_modules\@vscode\vsce'
    New-Item -ItemType Directory -Path $localVsceDirectory -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $localVsceDirectory 'vsce') -Value 'mock'
    $global:vsceTestCalls = @()
    $global:vsceTestExpectedToken = 'test-env-token'
    $global:vsceTestImplementation = (Get-Command vsce).ScriptBlock
    Remove-Item Function:\vsce
    function node {
        $global:vsceTestPrefix = $args[0]
        $remaining = @($args | Select-Object -Skip 1)
        & $global:vsceTestImplementation @remaining
    }
    [Environment]::SetEnvironmentVariable('VSCE_PAT', 'test-env-token', 'Process')
    $originalPath = $env:PATH
    try {
        $env:PATH = ''
        & (Join-Path $project 'update-vsix.ps1')
    } finally {
        $env:PATH = $originalPath
    }
    Assert ($global:vsceTestPrefix -eq (Join-Path $localVsceDirectory 'vsce')) 'Local vsce was not selected.'
    Assert (($global:vsceTestCalls -join ',') -eq 'package,publish') 'Local vsce did not run both operations.'
    Write-Output 'PASS: local vsce is used when no global command exists'
}
finally {
    [Environment]::SetEnvironmentVariable('VSCE_PAT', $originalToken, 'Process')
    Remove-Item -LiteralPath $root -Recurse -Force
    Remove-Variable -Scope Global -Name vsceTestCalls, vsceTestMode, vsceTestTemporary, vsceTestExpectedToken, vsceTestImplementation, vsceTestPrefix -ErrorAction SilentlyContinue
}
