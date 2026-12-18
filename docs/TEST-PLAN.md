# AetherOS 1.0 QA checklist

## Installation
- [ ] ISO checksum verified
- [ ] UEFI boot works
- [ ] Secure Boot behavior documented/tested where available
- [ ] Supported and compatibility-bypass paths clearly distinguished
- [ ] Windows 11 Pro x64 index selected
- [ ] English/Ukrainian/Russian language selection works
- [ ] Online and offline setup complete
- [ ] No destructive disk operation without confirmation
- [ ] Local account and password sign-in work
- [ ] WinRE launches and recovery tools work

## Windows integrity and servicing
- [ ] DISM health checks pass
- [ ] SFC passes
- [ ] Windows Update scans and installs updates
- [ ] Rollback/uninstall of a test update works where supported
- [ ] Defender and Firewall are healthy
- [ ] UAC behaves as expected
- [ ] Memory Integrity/VBS state matches hardware support and chosen policy
- [ ] Event Viewer has no new critical setup/servicing failures

## Applications and runtime
- [ ] App Installer/winget available
- [ ] Store works when selected in OOBE
- [ ] WebView2 dependencies work
- [ ] .NET Framework 3.5 deployment path works for the selected Windows build
- [ ] .NET LTS Runtime works
- [ ] Visual C++ x86/x64 packages validated
- [ ] DirectX Legacy/XNA Gaming Profile tested
- [ ] WezTerm starts PowerShell 7
- [ ] CMD and Windows PowerShell 5.1 remain available
- [ ] Git Bash works
- [ ] Software install failure does not break Windows setup

## Hardware and gaming
- [ ] AMD iGPU and NVIDIA dGPU drivers correct for host hardware
- [ ] Wi-Fi/Ethernet/Bluetooth/audio/camera/USB/storage drivers work
- [ ] Sleep/resume and power behavior checked
- [ ] Game Mode available
- [ ] GameInput/controllers tested
- [ ] Selected games launch
- [ ] Anti-cheat compatibility tested per game; no universal guarantee claimed
- [ ] OBS capture works
- [ ] GPU scheduling/VRR left to Windows and GPU drivers

## Release
- [ ] Critical test failures: zero
- [ ] Known noncritical issues documented
- [ ] ISO SHA-256 published
- [ ] Version and changelog included
- [ ] Release artifacts match tested build
