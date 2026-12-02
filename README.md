# NextraOS

**Debian 13 (trixie) aarch64** operating system image for
[unkernel](https://github.com/TeamFlaxia/unkernel), named NextraOS.

A **Flaxia sub-service** — separate from **Flaxia** and **Flaxia Studio**; it
is **not** part of Flaxia, and **not** part of unkernel. unkernel is a library.

Output `nextra.erofs`: read-only aarch64 root (`kwroot`, `kw-distro=nextra`)
with **gcc, libc6-dev, make** + unkernel base; **no networking**; offline.
Flaxia Studio mounts `/workspace`, runs `gcc file.c && ./a.out`, etc.

```sh
UNKERNEL_DIR=../unkernel ./build.sh      # -> nextra.erofs
```

## Chrome ("start like Chrome")

NextraOS can launch a **Chromium** browser in-guest (not Flaxia Studio) using
unkernel's GPU + wland. See [`docs/chrome.md`](docs/chrome.md). The minimal CLI
`nextra.erofs` is the verified default; the **`nextra-chrome`** variant
(`distro-chrome/`, adds `chromium` + mesa + wland) is built separately and
**not** pixel-verified in CI here.

## Layout

- `distro/` — NextraOS (CLI + gcc) unkernel distro
- `distro-chrome/` — NextraOS + Chromium (GPU/wland) variant
- `build.sh` — build against `TeamFlaxia/unkernel`

See [NOTICE.md](NOTICE.md) for licensing. SPDX-License-Identifier: GPL-2.0-or-later
