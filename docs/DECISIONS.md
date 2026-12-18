# Decisions, constraints, and items to resolve before image servicing

## Confirmed decisions
- AetherOS is a customized Windows 11 Pro image, not a new OS.
- Windows 11 x64 Pro, latest supported stable release at build time.
- Languages: English, Ukrainian (default), Russian.
- UEFI target; hardware compatibility bypass requested for unsupported devices, with clear warning.
- The original ISO is immutable; only a separate working copy may be mounted/modified.
- Official ADK + matching WinPE add-on, DISM, PowerShell; DISMTools GUI optional.
- Modular scripts, JSON/PSD1 configuration, Git + GitHub.
- Store optional; winget/App Installer retained.
- WezTerm + PowerShell 7 default; Windows PowerShell 5.1 and CMD retained for compatibility.
- App selection occurs in OOBE; chosen apps auto-install from official sources when online.

## Technical constraints / unresolved implementation details
1. **Target Windows build and ADK:** re-check Microsoft's release health and select an ADK/WinPE add-on that explicitly supports the chosen source build. Design-time Microsoft documentation lists ADK 10.1.26100.9457 for Windows 11 26H2/25H2/24H2 and ADK 10.1.28000.3481 for 26H1; do not mix these blindly.
2. **Disk space:** plan for at least 150 GB free on the build volume; 200–250 GB is more comfortable if VM disks/checkpoints and package caches share the same drive. Actual requirement depends on source image, updates, WIM/ESD size, scratch space, and number of VMs.
3. **UEFI USB:** ordinary UEFI firmware may not boot NTFS directly. Validate UEFI:NTFS media. Keep a FAT32 + DISM-split SWM fallback.
4. **PowerShell signing:** AllSigned requires trusted signatures for scripts/profile files. Do not enable it until the signing certificate, trust chain, and signed project scripts are prepared and tested.
5. **WinRAR replaced:** final selection is 7-Zip + NanaZip. Avoid duplicate file associations; use NanaZip for modern Explorer integration and 7-Zip CLI/engine capability where needed.
6. **Optional Store:** Store apps can auto-update only if Microsoft Store is installed and active. Apps installed by winget have their own update flow.
7. **Edge/WebView2:** remove Edge browser only after auditing WebView2 and system dependencies.
8. **Offline OOBE:** optional online installers must be deferred/retried if internet is unavailable; Windows setup must still complete.
9. **Hybrid graphics:** the chosen Lenovo laptop has AMD integrated graphics and NVIDIA discrete graphics. GPU detection must install both compatible driver stacks when applicable.
10. **DaVinci Resolve:** install only the selected free edition; check current hardware requirements and GPU compatibility before including it in OOBE.
11. **.NET Framework 3.5:** method depends on the exact Windows release/build. Detect the target release; use the supported feature/installer path for that release, not a hard-coded method.
12. **Compatibility bypass:** keep the requested bypass isolated in the Setup customization module, document the support/updates caveat, and do not disable TPM/Secure Boot/VBS when hardware supports them.
13. **No destructive actions:** no partitioning, formatting, firmware changes, or host Windows debloating in the ISO build pipeline.

## Not approved yet
- Exact Windows source ISO/build and its SHA-256.
- Exact driver packages and versions.
- Exact list of legacy Visual C++ redistributables.
- Certificate used to sign PowerShell scripts under AllSigned.
- Exact OOBE UI implementation framework.
- Whether VM test uses Hyper-V or VMware first.
