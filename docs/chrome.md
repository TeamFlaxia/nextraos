# NextraOS + Chrome (Chromium)

"Start like Chrome" means NextraOS can launch a real **Chromium** browser
**in the guest**, drawn into the page — not Flaxia Studio, not a web app inside
unkernel. This is a NextraOS sub-service feature, separate from Flaxia.

## Build the Chromium variant

```sh
# distro-chrome/ adds: chromium, mesa-utils, libegl-mesa0, libgles2,
# xvfb, xauth, fonts-dejavu-core  on top of NextraOS
UNKERNEL_DIR=../unkernel ./build.sh --variant chrome   # -> nextra-chrome.erofs
```

Chromium needs **GPU** + **wland** (unkernel virtio-gpu + guest Mesa + WebGPU)
or software rendering (`xvfb-run`). `nextra-chrome` image is built separately
and **not pixel-verified** here (needs GPU/WebGPU + serving; sandbox can't
verify pixels).

## Launch

unkernel desktop mode + `wland` (unkernel `gl` + `vk`, same-origin, served,
COOP/COEP):

```js
const vm = await createKernel({ distro: "/nextra-chrome.erofs", gl: true });
await vm.gl.ready;
await vm.exec("apt-get", ["install","-y","mesa-utils","libegl-mesa0","libgles2"]);
// in guest: wland chromium  (or `wland foot`-style: `wland chromium --no-sandbox`)
```

or in-guest X11 + `xvfb-run`:

```sh
wland chromium --no-sandbox --disable-gpu
# or: xvfb-run -a chromium --no-sandbox
```

See unkernel `README` "Run desktop apps on the GPU" + `wland`. **Not part of
Flaxia Studio.**
