# Memory Layout Decisions

- Physical load address (LMA): 0x200000 — 2 MiB, above legacy holes.
- Kernel virtual base (VMA): 0xFFFFFFFF80000000 — higher half, 2 MiB aligned.
- Initial page size: 2 MiB, using page-directory large-page entries.
- Constant offset: VMA - LMA = 0xFFFFFFFF7FE00000.
