[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$SourceIso,
    [string]$WorkspaceRoot = "$env:SystemDrive\AetherOS",
    [ValidateRange(50, 2000)]
    [int]$MinimumFreeGB = 200
)
$ErrorActionPreference = 'Stop'
$results = [System.Collections.Generic.List[object]]::new()
function Add-Check {
    param([string]$Name, [bool]$Passed, [string]$Details)
    $results.Add([pscustomobject]@{
        Check = $Name
        Status = if ($Passed) { 'PASS' } else { 'FAIL' }
        Details = $Details
    })
}
$os = Get-CimInstance Win32_OperatingSystem
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
Add-Check 'Windows 11 host' ([int]$os.BuildNumber -ge 22000) "$($os.Caption), build $($os.BuildNumber)"
Add-Check '64-bit Windows' ([Environment]::Is64BitOperatingSystem) $env:PROCESSOR_ARCHITECTURE
Add-Check 'Administrator session' $isAdmin 'Required for later servicing; this script is read-only.'
Add-Check 'DISM available' (Test-Path "$env:SystemRoot\System32\dism.exe") "$env:SystemRoot\System32\dism.exe"
$pf86 = [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
$oscdimg = Join-Path $pf86 'Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\Oscdimg\oscdimg.exe'
Add-Check 'Windows ADK Oscdimg' (Test-Path $oscdimg) $oscdimg
$iso = Get-Item -LiteralPath $SourceIso
$hash = Get-FileHash -LiteralPath $iso.FullName -Algorithm SHA256
Add-Check 'Source ISO readable and plausible size' ($iso.Length -gt 1GB) ("{0:N2} GB" -f ($iso.Length / 1GB))
$root = [IO.Path]::GetPathRoot([IO.Path]::GetFullPath($WorkspaceRoot))
$device = $root.TrimEnd('\')
$drive = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$device'"
$free = if ($drive) { [math]::Round($drive.FreeSpace / 1GB, 1) } else { 0 }
Add-Check "Workspace free space (minimum $MinimumFreeGB GB)" ($free -ge $MinimumFreeGB) "$root has $free GB free."
Write-Host ''
Write-Host 'AetherOS build-host preflight (read-only)' -ForegroundColor Cyan
$results | Format-Table -AutoSize
Write-Host "ISO SHA-256: $($hash.Hash)" -ForegroundColor Yellow
Write-Host 'No ISO was mounted, modified, or rebuilt.' -ForegroundColor Green
if (($results | Where-Object Status -eq 'FAIL').Count -gt 0) {
    Write-Host 'Resolve failed checks before image servicing.' -ForegroundColor Red
    exit 1
}
