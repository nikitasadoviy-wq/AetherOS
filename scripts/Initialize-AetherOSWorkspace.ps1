[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$ProjectRoot = [System.IO.Path]::GetFullPath($ProjectRoot)

$requiredDirectories = @(
    'config', 'docs', 'scripts', 'modules', 'tests',
    'source', 'work', 'mount', 'packages', 'drivers', 'logs', 'output'
)

if (-not (Test-Path -LiteralPath $ProjectRoot -PathType Container)) {
    throw "Project root does not exist: $ProjectRoot"
}

foreach ($relativePath in $requiredDirectories) {
    $path = Join-Path $ProjectRoot $relativePath
    if (-not (Test-Path -LiteralPath $path -PathType Container)) {
        if ($PSCmdlet.ShouldProcess($path, 'Create workspace directory')) {
            New-Item -ItemType Directory -Path $path -Force | Out-Null
        }
    }
}

Write-Host "AetherOS workspace is ready: $ProjectRoot" -ForegroundColor Green
Write-Host 'This script only creates project directories. It does not mount or modify Windows images.'
