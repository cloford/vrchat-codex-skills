[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectRoot,
    [Parameter(Mandatory = $true)]
    [string[]]$RelativePath,
    [string]$BackupRoot
)

$ErrorActionPreference = 'Stop'
$resolvedProject = (Resolve-Path -LiteralPath $ProjectRoot).Path.TrimEnd('\')
if (-not $BackupRoot) { $BackupRoot = Join-Path $resolvedProject 'CodexBackups' }
$backupBase = [System.IO.Path]::GetFullPath($BackupRoot)
$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss-fff'
$destination = Join-Path $backupBase $timestamp
$blocked = @('', '.', 'Assets', 'Packages', 'ProjectSettings')
$entries = @()

foreach ($relative in $RelativePath) {
    $normalized = $relative.Trim().TrimStart('\', '/').TrimEnd('\', '/')
    if ($blocked -contains $normalized) { throw "Backup target is too broad: $relative" }
    $source = [System.IO.Path]::GetFullPath((Join-Path $resolvedProject $normalized))
    if (-not ($source.StartsWith($resolvedProject + '\', [System.StringComparison]::OrdinalIgnoreCase))) {
        throw "Path is outside the Unity project: $relative"
    }
    if (-not (Test-Path -LiteralPath $source)) { throw "Backup target was not found: $relative" }
    $entries += [ordered]@{ relativePath = $normalized; source = $source }
}

New-Item -ItemType Directory -Path $destination -Force | Out-Null
foreach ($entry in $entries) {
    $target = Join-Path $destination $entry.relativePath
    $targetParent = Split-Path -Parent $target
    New-Item -ItemType Directory -Path $targetParent -Force | Out-Null
    Copy-Item -LiteralPath $entry.source -Destination $target -Recurse -Force
    $metaSource = $entry.source + '.meta'
    if (Test-Path -LiteralPath $metaSource -PathType Leaf) {
        Copy-Item -LiteralPath $metaSource -Destination ($target + '.meta') -Force
    }
}

$manifest = [ordered]@{
    createdAt = (Get-Date).ToString('o')
    projectRoot = $resolvedProject
    backupRoot = $destination
    items = $entries
}
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $destination 'backup-manifest.json') -Encoding UTF8
$destination
