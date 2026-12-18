# AetherOS 1.0 — Approved Specification

## Identity
- Name: AetherOS
- Type: customized Windows 11 Pro installation image (not a new OS)
- Target: x64, Gaming-oriented, English/Ukrainian/Russian language support
- Default language: Ukrainian
- Base policy: latest supported stable Windows 11 x64 release at build time; verify release health again before downloading
- Current design-time reference: Windows 11 26H2; must be revalidated at build time

## Installation and OOBE
- Minimal Setup branding (AetherOS name/logo); retain standard Windows Setup behavior
- Custom modular AetherOS Welcome Wizard
- Local account; user-chosen account name; standard password sign-in
- Online and offline installation; offline install must not fail because optional software cannot download
- UEFI/GPT standard layout; automatic partitioning only after explicit user confirmation; manual disk selection available
- Warn before every destructive formatting/deletion operation
- Keep full WinRE; add branding only where supported and tested
- WinPE changes: minimal; add only necessary verified storage/network drivers
- Hardware compatibility bypass requested for unsupported devices. Keep security features enabled when hardware supports them; show unsupported-device warning. No promise of Microsoft support/updates on unsupported hardware.

## UI
- Minimalist Gaming UI, dark theme, wallpaper-derived accent, AetherOS wallpapers
- Categorized Start menu, minimal pins, recommendations disabled
- Explorer: Quick Access; show extensions and hidden files; cleaned sidebar; classic full context menu
- Desktop: This PC + Recycle Bin
- Group SSD/HDD/USB distinctly where achievable without replacing Explorer
- Transparency enabled; partially reduced animation; standard effects; standard Windows sounds
- 100% DPI default, but allow Windows display scaling controls
- Unanswered choices remain at safe Windows defaults until confirmed

## Applications
See config/software-catalog.json.
- OOBE lets the user choose optional applications; selected applications install automatically after consent.
- Prefer official vendor downloads and verify signatures/hashes where available.
- If offline, defer optional installs and provide retry; do not block Windows setup.
- Default browser Firefox; Zen Browser optional additional browser.
- Primary terminal WezTerm; PowerShell 7 preferred, retain Windows PowerShell 5.1 and CMD for compatibility.
- Git for Windows includes Git Bash; GitHub Desktop separately.
- Store optional; App Installer/winget retained.

## Runtime and gaming compatibility
- .NET Framework 3.5 requested by default; deployment method must be selected by exact Windows release/build, because supported servicing differs by release
- Preserve .NET Framework 4.x
- Current supported .NET LTS preferred; verify at build time
- Common signed Visual C++ x86/x64 redistributables; older packages only where required by game/app compatibility profile
- DirectX Legacy and XNA offered in Gaming Profile
- Preserve WebView2 and Windows AppX/framework dependencies needed by apps
- Preserve GameInput and required gaming dependencies; Xbox Services optional
- Remove Xbox Game Bar per user request, but test GameInput and dependent apps
- Game Mode enabled; standard Windows fullscreen/windowed behavior
- Maximum practical anti-cheat compatibility; do not bypass anti-cheat protections

## Drivers
- Official manufacturer drivers installed after Windows setup where compatible
- Automatic detection for AMD/Intel/NVIDIA hardware; install all applicable GPU driver stacks (hybrid graphics can require both iGPU and dGPU packages)
- Storage drivers for Setup only when required
- Broad network driver coverage; Windows Update + Plug and Play for peripherals
- GPU driver updates controlled separately from ordinary device drivers

## Services and components
- Aggressive but selective service reduction; no blanket disabling
- Preserve Defender, Firewall, Windows Update, audio, Bluetooth, camera, printing, HID, driver and servicing dependencies
- Store optional; App Installer/winget retained
- Edge browser removal only after dependency audit; WebView2 retained when needed
- Hyper-V/Sandbox available but not automatically enabled
- Preserve Media Foundation, audio, codecs, capture and multimedia dependencies despite trimming consumer apps
- SMB1 disabled; SMB2/3 available; file sharing off by default
- Storage Spaces optional; ReFS not default; NTFS system volume; FAT32/exFAT support preserved

## Security and privacy
- Defender + Firewall retained
- UAC standard default
- Preserve VBS/Memory Integrity where supported and compatible
- BitLocker not auto-enabled; capability kept where supported
- Required diagnostics only; optional diagnostics disabled where supported
- Windows Hello not used for sign-in; preserve unrelated authentication dependencies
- User-requested reduction of optional SmartScreen checks must be implemented carefully and documented; do not remove core security infrastructure
- Requested compatibility bypass for unsupported Windows 11 hardware must be documented and separated from security-feature configuration

## Updates and servicing
- Security/quality updates installed automatically and promptly
- Feature updates deferred about 30 days where supported
- Preview/Insider updates not automatic
- Prefer user-controlled restart; respect Windows servicing safeguards
- Disable internet peer-to-peer Delivery Optimization; preserve normal update delivery
- Safe component cleanup only after successful servicing; preserve rollback ability

## Performance, network, registry
- Best Performance power plan default; don't force-disable thermal/platform power protections
- No custom Gaming profile; normal Game Mode enabled
- Minimal startup; system-managed pagefile; standard Windows Search/SysMain behavior
- Windows scheduled SSD/HDD maintenance and TRIM
- Only verified, reversible Registry tweaks; HKLM for machine-wide defaults, HKCU for per-user settings
- Keep regedit and gpedit unrestricted
- Preserve IPv4 + IPv6, automatic addressing, DNS choices (automatic/Cloudflare/Google)
- Network discovery and file sharing off by default; VPN/proxy and network diagnostics retained

## Build and release
- Host: Windows 11 Pro on Lenovo IdeaPad Gaming 3 (Ryzen 5 5500H, 16 GB RAM, AMD integrated graphics + NVIDIA RTX 2050 Laptop GPU 4 GB; re-check hardware before build)
- Space planning: 150 GB free minimum, 200 GB recommended, 250 GB comfortable if VM disks/checkpoints share the build volume
- Toolchain: matching Windows ADK + WinPE add-on, DISM, PowerShell 7; DISMTools optional GUI
- Modular PowerShell scripts; JSON/PSD1 configuration; Git + GitHub
- Source ISO immutable; separate working copy; no direct modification of source media
- NTFS installation media requested; test UEFI:NTFS and also provide FAT32 + split-SWM path if needed for compatibility
- Release: ISO + SHA-256
- Version numbers: AetherOS 1.0, 1.1, 1.2...
- Testing: VM + physical PC; complete setup/OOBE, app/game, driver, security/update tests; release only after critical tests pass
