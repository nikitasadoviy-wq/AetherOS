[CmdletBinding()]
param(
    [string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot),
    [int]$MinimumFreeSpaceGB = 150,
    [int]$RecommendedFreeSpaceGB = 200
)

$ErrorActionPreference = 'Stop'
$ProjectRoot = [System.IO.Path]::GetFullPath($ProjectRoot)

function Write-Check {
    param([string]$Name, [string]$Status, [string]$Details)
    [pscustomobject]@{ Check = $Name; Status = $Status; Details = $Details }
}

$results = [System.Collections.Generic.List[object]]::new()

if (-not $IsWindows -and $PSVersionTable.PSVersion.Major -ge 6) {
    $results.Add((Write-Check 'Host OS' 'FAIL' 'Run this preflight on the selected Windows 11 Pro build host.'))
    $results | Format-Table -AutoSize
    exit 2
}

try {
    $os = Get-CimInstance -ClassName Win32_OperatingSystem
    $arch = $os.OSArchitecture
    $results.Add((Write-Check 'Host OS' 'INFO' "$($os.Caption); version $($os.Version); build $($os.BuildNumber); $arch"))
} catch {
    $results.Add((Write-Check 'Host OS' 'WARN' "Could not query OS details: $($_.Exception.Message)"))
}

$results.Add((Write-Check 'PowerShell' 'INFO' "$($PSVersionTable.PSVersion) ($($PSVersionTable.PSEdition))"))

$dism = Get-Command -Name dism.exe -ErrorAction SilentlyContinue
if ($dism) {
    $results.Add((Write-Check 'DISM' 'OK' $dism.Source))
} else {
    $results.Add((Write-Check 'DISM' 'FAIL' 'dism.exe was not found in PATH.'))
}

$oscdimg = Get-Command -Name oscdimg.exe -ErrorAction SilentlyContinue
if ($oscdimg) {
    $results.Add((Write-Check 'Oscdimg (ADK)' 'OK' $oscdimg.Source))
} else {
    $results.Add((Write-Check 'Oscdimg (ADK)' 'WARN' 'Not found in PATH. Install/locate the matching Windows ADK Deployment Tools before ISO creation.'))
}

$driveRoot = [System.IO.Path]::GetPathRoot($ProjectRoot)
try {
    $driveName = $driveRoot.TrimEnd('\').TrimEnd(':')
    $drive = Get-PSDrive -Name $driveName -ErrorAction Stop
    $freeGB = [math]::Round($drive.Free / 1GB, 1)
    if ($freeGB -lt $MinimumFreeSpaceGB) {
        $status = 'FAIL'
        $detail = "$freeGB GB free; minimum planning target is $MinimumFreeSpaceGB GB. Free space before image servicing."
    } elseif ($freeGB -lt $RecommendedFreeSpaceGB) {
        $status = 'WARN'
        $detail = "$freeGB GB free; workable, but $RecommendedFreeSpaceGB GB or more is preferred, especially if VM files share this volume."
    } else {
        $status = 'OK'
        $detail = "$freeGB GB free."
    }
    $results.Add((Write-Check 'Free disk space' $status $detail))
} catch {
    $results.Add((Write-Check 'Free disk space' 'WARN' "Could not determine free space: $($_.Exception.Message)"))
}

$admin = $false
try {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = [Security.Principal.WindowsPrincipal]::new($identity)
    $admin = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
} catch { }
$results.Add((Write-Check 'Current elevation' 'INFO' $(if ($admin) { 'Elevated administrator session.' } else { 'Not elevated. Some later DISM operations will require an elevated session.' })))

$adkKeyPaths = @(
    'HKLM:\SOFTWARE\Microsoft\Windows Kits\Installed Roots',
    'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows Kits\Installed Roots'
)
$adkFound = $false
foreach ($keyPath in $adkKeyPaths) {
    if (Test-Path -LiteralPath $keyPath) { $adkFound = $true; break }
}
if ($adkFound) {
    $results.Add((Write-Check 'Windows ADK registry' 'INFO' 'An ADK installation registry key was found. Verify the exact ADK/WinPE version matches the target Windows image.'))
} else {
    $results.Add((Write-Check 'Windows ADK registry' 'WARN' 'ADK not detected. Do not install until the target Windows release/build is confirmed.'))
}

$results | Format-Table -AutoSize

$failCount = @($results | Where-Object Status -eq 'FAIL').Count
if ($failCount -gt 0) {
    Write-Warning "Preflight found $failCount blocking issue(s). No image was modified."
    exit 2
}
Write-Host 'Preflight completed. This check is read-only and did not modify any Windows image.' -ForegroundColor Green
