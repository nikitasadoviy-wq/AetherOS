# AetherOS 1.0 — Windows 11 Pro Custom Image

AetherOS is a customized Windows 11 Pro installation image. It is **not** a new operating system. The project keeps Microsoft's Windows kernel, servicing stack, drivers, APIs, and system architecture.

## License

The original AetherOS project scripts, configuration, and documentation are licensed under **GNU GPL-3.0-only**; see [`LICENSE`](LICENSE). This license does not apply to Microsoft Windows, Microsoft components, OEM drivers, or separately distributed third-party software. Their original licenses remain in force. AetherOS is not affiliated with or endorsed by Microsoft.

## Project status

- Requirements interview: complete (20/20 sections)
- Final software choices: approved; some runtime/package details remain to be verified
- Workspace scaffold: prepared
- Image modification: **not started**
- No Windows image has been mounted, changed, or rebuilt by this scaffold

## Safety and reproducibility rules

1. Keep the downloaded Microsoft ISO immutable in `source/`.
2. Verify its SHA-256 and record edition, language, architecture, release, and build.
3. Copy/extract to `work/`; all servicing happens on a working copy.
4. Never run destructive disk/partition commands as part of image building.
5. Do not remove servicing, recovery, security, Store/AppX, media, or driver dependencies without a documented test.
6. Every build stage must log its actions and stop on a critical error.
7. Release only after VM and physical-hardware tests pass.
8. Scripts in this starter package are preflight/workspace tools only. They do not modify Windows images.

## Quick start (on the selected Windows 11 Pro build host)

1. Extract this project folder to a local NTFS volume.
2. Open PowerShell 7 (the project's preferred shell) or Windows PowerShell 5.1.
3. Run `./scripts/Initialize-AetherOSWorkspace.ps1` to create the workspace folders.
4. Run `./scripts/Test-AetherOSPrerequisites.ps1` for a read-only host check.
5. Review `docs/DECISIONS.md` and `docs/BUILD-PLAN.md` before downloading tools or an ISO.

Do not place a Windows ISO, WIM/ESD, mounted image, third-party installers, or logs containing personal information in Git history.

## Folder map

- `config/` — approved project, software, and policy data
- `docs/` — specification, decisions, build plan, and QA plan
- `scripts/` — safe initialization and read-only preflight scripts
- `modules/` — reusable PowerShell modules (future build logic)
- `tests/` — automated validation (to be implemented)
- `source/` — immutable Microsoft source ISO (ignored by Git)
- `work/` — extracted working copy (ignored by Git)
- `mount/` — temporary DISM mount points (ignored by Git)
- `packages/` — verified installers/package cache (ignored by Git)
- `drivers/` — separately verified OEM drivers (ignored by Git)
- `logs/` — build and validation logs (ignored by Git)
- `output/` — final ISO and release artifacts (ignored by Git)
