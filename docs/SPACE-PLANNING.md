# Build volume space planning

Planning target for this project:

- 150 GB free: minimum planning threshold before image servicing.
- 200 GB free: recommended for a normal build plus staging/cache.
- 250 GB or more: comfortable if VM disks, checkpoints, package cache and extracted media share the same volume.

These are planning margins, not Microsoft's formal requirements. Actual usage depends on ISO size, WIM/ESD, update packages, scratch space, mount behavior, selected applications, and VM snapshots.

Keep the original ISO, working tree, mounted image scratch, package cache, and output logically separated. Never store build intermediates on a drive whose health is already degraded. Check SMART/health and free space before use.
