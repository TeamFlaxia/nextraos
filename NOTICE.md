# NextraOS — licensing

NextraOS is a **Flaxia sub-service**, separate from **Flaxia** and **Flaxia
Studio**. It is not part of unkernel.

## Components

| Component | License | Relationship |
|---|---|---|
| **NextraOS additions** (this repo: build scripts, rootfs additions, launcher) | **GPL-2.0-or-later** | own |
| **unkernel** kernel `unkernel.wasm` (`TeamFlaxia/unkernel`, fork of `pithings/unkernel`) | **GPL-2.0-only** | **library**, separate repo, separately loaded, not relicensed; source offered in `TeamFlaxia/unkernel` |
| **unkernel SDK** | **MIT** | library |
| **Debian 13 (trixie) aarch64** + installed packages (gcc, libc6-dev, make, Chromium variant, mesa, …) | per-package (GPL/LGPL/BSD/…) | image contents; see `/usr/share/doc/*/copyright` in image |

## Flaxia / Flaxia Studio vs NextraOS vs unkernel

- **TeamFlaxia/flaxia**, **TeamFlaxia/flaxia-studio**: **AGPL-3.0-only**
- **TeamFlaxia/unkernel**: **MIT (SDK) + GPL-2.0-only (kernel)** — a **library**
- **TeamFlaxia/nextraos** (NextraOS): **GPL-2.0-or-later** (+ Debian package
  licenses + GPL-2.0-only unkernel kernel inside the image) — a **sub-service**
  producing an OS image, **not** part of Flaxia proper

## On "AGPL Studio + MIT/GPL library"

Flaxia Studio (AGPL-3.0-only) consumes unkernel as a **separately distributed
library** (`github:TeamFlaxia/unkernel`, `unkernel.wasm`, same-origin, separate
repo, its own license preserved). NextraOS ships as a **separate
sub-service/image**. We do **not** relicense unkernel; its notices are kept.

> **Caveat (not legal advice):** AGPL-3.0 and GPL-2.0-only have known
> compatibility questions in a single combined work. Keeping unkernel a
> distinct library/sub-service with intact notices is the mitigation; **confirm
> with counsel** for redistribution. Flaxia's own AGPL does not extend to
> unkernel or NextraOS, and vice versa.
