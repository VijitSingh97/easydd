# Changelog

## 0.0.6 — 2026-11-28

- Stop decompressing an `.xz` image once it grows past the largest eligible disk or the free space beside the file (keeping 1 GiB free). A hostile or mislabeled file can no longer fill the startup disk, and an image too large for every disk fails early.

## 0.0.5 — 2026-11-28

- Check for an eligible disk before decompressing an `.xz` image, using the uncompressed size recorded in the file. A missing or too-small disk is now reported immediately instead of after the full decompression.

## 0.0.4 — 2026-11-28

- Closing the terminal now behaves like Ctrl+C: easydd deletes the temporary decompressed copy of an `.xz` image instead of leaving it behind, and waits for an in-progress write to stop.

## 0.0.3 — 2026-11-28

- Accept xz-compressed `.img.xz` and `.iso.xz` images. easydd decompresses them with a progress bar into a temporary folder beside the source, verifies them fully before offering disks, and deletes the copy on exit.
- Complete `.img.xz` and `.iso.xz` filenames in zsh. Previously, a directory matching the typed prefix hid them.

## 0.0.2 — 2026-10-06

- Resolve APFS startup and source partitions through their whole physical parents.
- Use macOS's physical-disk list when partition metadata omits physicality or Apple storage reports `Unknown`.
- Continue rejecting virtual parents, disk images, and unresolved backing storage.

## 0.0.1 — 2026-10-06

- Write uncompressed raw `.img` and `.iso` images to external macOS disks.
- Show disk name, capacity, device path, and connection type before selection.
- Exclude internal, virtual, read-only, undersized, startup, and source disks.
- Require exact device-path confirmation and recheck the disk before writing.
- Show a progress bar with elapsed time, transfer rate, and estimated time left.
- Flush writes and eject the target after successful completion.
- Include Homebrew installation, zsh completion, and mocked macOS CI tests.
