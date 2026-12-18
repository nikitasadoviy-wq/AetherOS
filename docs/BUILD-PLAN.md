# Build plan (implementation phases)

## Phase 0 — Host preflight (read-only)
- Confirm Windows 11 Pro x64 host and admin availability.
- Check free space and filesystem.
- Check PowerShell, DISM, Windows ADK, WinPE add-on, oscdimg, Hyper-V/VMware availability.
- Do not install tools automatically; present official download locations and ask for approval.

## Phase 1 — Source acquisition and verification
- Download Windows 11 Pro x64 ISO from Microsoft.
- Record exact release/build, language, edition/index, publication date, source URL, and SHA-256.
- Keep source ISO immutable in source/.

## Phase 2 — Workspace and image inspection
- Copy/extract source contents into work/.
- Inspect install.wim or install.esd indexes and identify Pro index.
- Record Boot.wim indexes and image metadata.
- Verify servicing stack and ADK compatibility before mounting.

## Phase 3 — Offline image servicing
- Mount a working copy of the correct Pro index.
- Apply only approved, supported language packages, updates, features, drivers and registry defaults.
- Preserve servicing, recovery, security, AppX/Store, media and driver dependencies.
- Save logs and a checkpoint after each module.

## Phase 4 — Setup, OOBE and software deployment
- Keep standard Microsoft Setup behavior; apply minimal AetherOS branding.
- Configure answer file and custom Welcome Wizard using supported Windows deployment mechanisms.
- Deploy selected apps only after user selection and consent.
- Verify signatures/hashes; defer optional online installs if offline.

## Phase 5 — Rebuild ISO
- Commit/unmount image cleanly.
- Rebuild bootable ISO with supported ADK tools.
- Create both UEFI:NTFS and FAT32 + split-SWM USB paths where feasible.
- Calculate final SHA-256 and write release manifest/changelog.

## Phase 6 — Test and release
- VM tests (UEFI, Secure Boot where possible, TPM virtual device where possible, offline/online setup, rollback, update).
- Physical laptop tests: hybrid GPU, Wi-Fi, Bluetooth, audio, sleep, storage, peripherals, games and anti-cheats.
- Release only when all critical gates pass.
