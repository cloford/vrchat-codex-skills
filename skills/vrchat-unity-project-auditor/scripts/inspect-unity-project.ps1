[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectRoot
)

$ErrorActionPreference = 'Stop'
$resolvedRoot = (Resolve-Path -LiteralPath $ProjectRoot).Path
$assetsPath = Join-Path $resolvedRoot 'Assets'
$projectSettingsPath = Join-Path $resolvedRoot 'ProjectSettings'
$packagesPath = Join-Path $resolvedRoot 'Packages'

if (-not (Test-Path -LiteralPath $assetsPath -PathType Container) -or
    -not (Test-Path -LiteralPath $projectSettingsPath -PathType Container) -or
    -not (Test-Path -LiteralPath $packagesPath -PathType Container)) {
    throw "Not a recognized Unity project: $resolvedRoot"
}

$projectVersionFile = Join-Path $projectSettingsPath 'ProjectVersion.txt'
$manifestFile = Join-Path $packagesPath 'manifest.json'
$projectVersion = $null
if (Test-Path -LiteralPath $projectVersionFile) {
    $versionLine = Get-Content -LiteralPath $projectVersionFile -Encoding UTF8 | Where-Object { $_ -match '^m_EditorVersion:' } | Select-Object -First 1
    if ($versionLine) { $projectVersion = ($versionLine -split ':', 2)[1].Trim() }
}

$manifestText = if (Test-Path -LiteralPath $manifestFile) { Get-Content -LiteralPath $manifestFile -Raw -Encoding UTF8 } else { '' }
$allFiles = Get-ChildItem -LiteralPath $assetsPath -Recurse -File -ErrorAction SilentlyContinue
$extensions = @('.unity', '.prefab', '.anim', '.controller', '.mat')
$counts = [ordered]@{}
foreach ($extension in $extensions) {
    $counts[$extension.TrimStart('.')] = @($allFiles | Where-Object { $_.Extension -ieq $extension }).Count
}

$result = [ordered]@{
    projectRoot = $resolvedRoot
    unityVersion = $projectVersion
    unityLocked = Test-Path -LiteralPath (Join-Path $resolvedRoot 'Temp\UnityLockfile')
    dependencies = [ordered]@{
        vrcSdk = [bool]($manifestText -match 'com\.vrchat\.(avatars|base)')
        modularAvatar = [bool]($manifestText -match 'nadena\.dev\.modular-avatar')
        lilToon = [bool]($manifestText -match 'liltoon|jp\.lilxyzw\.liltoon')
    }
    assetCounts = $counts
}

$result | ConvertTo-Json -Depth 5
