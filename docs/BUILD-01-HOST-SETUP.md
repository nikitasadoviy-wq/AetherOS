# Build stage 01 — host and source validation

This stage is intentionally read-only. It verifies the build host and computes the source ISO SHA-256 before any Windows image is mounted or modified.

## Build host

The selected host is the Lenovo IdeaPad Gaming 3 (Ryzen 5 5500H, 16 GB RAM, AMD iGPU + NVIDIA RTX 2050). Keep at least **200 GB free** on the workspace volume; 250 GB is more comfortable if a VM will also be used. Check the Micron drive's SMART health before using it as a build volume.

## Required tools

- Windows 11 Pro x64, fully updated
- Windows ADK Deployment Tools, including DISM and Oscdimg
- Windows PE add-on matching the selected Windows release
- PowerShell 7 (preferred)
- Hyper-V or VMware later, for validation

Do not assume an older ADK supports a newer Windows image. Confirm the ADK and WinPE versions match the image we choose.

## First run

1. Clone or pull this repository on the Windows build host.
2. Put the untouched Microsoft ISO in a local `source` folder. Do not commit it to Git.
3. Compare its SHA-256 with Microsoft's published hash for that exact download.
4. Open an elevated PowerShell session.
5. Run:

```powershell
.\scripts\Test-AetherOSBuildHost.ps1 -SourceIso 'D:\AetherOS\source\Win11.iso'
```

The script checks Windows version and architecture, administrator status, DISM, ADK Oscdimg, ISO readability and hash, and free space. It does not mount, extract, alter, or rebuild the ISO.

## Stop conditions

Do not proceed if the ISO hash cannot be verified, free space is below 200 GB, ADK tools are missing, or the host is not Windows 11 x64. Fix failed checks first.
