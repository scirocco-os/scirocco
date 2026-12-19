# Scirocco

> A modern desktop on solid ground.

Scirocco is a Debian 13 (Trixie) stable spin that boots into the
[Niri](https://niri-wm.github.io/niri/) compositor with
[Dux Shell](https://github.com/duxlabs-dev/dux-shell): a working base to start
from, using only Debian and Dux Labs packages, with their code untouched and
the Scirocco look on top.

Scirocco is an **unofficial** project. It is not affiliated with, or endorsed
by, the Debian Project, the Niri developers or Dux Labs.

## Status

Alpha. The first preview, 13.0 Alpha 1, is on the
[releases page](https://github.com/scirocco-os/scirocco/releases).

## Building the ISO

Requires Docker or Podman. QEMU and OVMF are needed only to boot the image.

```sh
make packages                     # build the scirocco-* packages into packages/out
make iso                          # build them and iso/out/scirocco-amd64.hybrid.iso
make iso CONTAINER_ENGINE=podman  # Podman, run as root
make run                          # boot it in QEMU with UEFI
make clean                        # remove packages/out and iso/out
```

Niri needs a 3D-capable GPU: `make run` uses `virtio-vga-gl`.
The live session logs in as `scirocco` (password `live`).

## Credits

- [Debian](https://www.debian.org), the base of everything.
- [Niri](https://niri-wm.github.io/niri/), by [Ivan Molodetskikh](https://github.com/YaLTeR) and contributors.
- [Dux Labs](https://duxlabs.dev), for Dux Shell, Dux Greeter, Dux Edit and
  their Debian packages.
- [TileOS](https://gitlab.com/tile-os/iso-builder), whose live-build setup
  served as a structural reference.

## Use of AI

Parts of this repository were written with the help of AI tools (Claude, by
Anthropic). Every change is reviewed by a human before it is merged.

## License

[MIT](LICENSE).
