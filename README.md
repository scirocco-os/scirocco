<p align="center">
  <img src="packages/scirocco/branding/scirocco-logo.svg" alt="" width="96">
</p>

<h1 align="center">Scirocco</h1>

<p align="center">A modern desktop on solid ground.</p>

Scirocco is a derivative of Debian 13 (Trixie) stable that boots into the
[Niri](https://niri-wm.github.io/niri/) compositor with
[Dux Shell](https://github.com/duxlabs-dev/dux-shell): a working base to start
from, using only Debian and Dux Labs packages, with their code untouched and
the Scirocco look on top.

Scirocco is an **unofficial** project. It is not affiliated with, or endorsed
by, the Debian Project, the Niri developers or Dux Labs. Debian is a registered
trademark owned by Software in the Public Interest, Inc.

## Building the ISO

Requires Docker or Podman, on an amd64 or arm64 machine: the ISO gets the same
architecture. QEMU and OVMF are needed only to boot the amd64 image.

```sh
make packages                     # build the scirocco-* packages into packages/out
make iso                          # build them and iso/out/scirocco-*.hybrid.iso
make iso CONTAINER_ENGINE=podman  # Podman, run as root
make run                          # boot the amd64 one in QEMU with UEFI
make clean                        # remove packages/out and iso/out
```

Niri needs a 3D-capable GPU: `make run` uses `virtio-vga-gl`.
The live session logs in as `scirocco` (password `live`).

## Credits

Scirocco is built on the work of these projects, and we are grateful to each
of them:

- [Debian](https://www.debian.org), the base of everything, with
  [live-build](https://salsa.debian.org/live-team/live-build) for the ISO.
- [Niri](https://niri-wm.github.io/niri/), by
  [Ivan Molodetskikh (YaLTeR)](https://github.com/YaLTeR) and contributors.
- [Dux Labs](https://duxlabs.dev), with [bbedward](https://github.com/bbedward),
  [purian23](https://github.com/purian23) and contributors, for Dux Shell, Dux
  Greeter, Dux Edit, Dux Calendar and the Debian packages of Niri.
- [Calamares](https://calamares.io), the installer.
- [GNOME](https://www.gnome.org), for Files and the other GNOME apps.
- [openSUSE Build Service](https://build.opensuse.org), which builds and hosts
  the Scirocco packages.
- [Rosé Pine](https://rosepinetheme.com), the palette behind the Scirocco
  look.
- [TileOS](https://tile-os.com), by
  [Aleksey Samoilov](https://gitlab.com/Sunderland93) and contributors, whose
  [live-build setup](https://gitlab.com/tile-os/iso-builder) was a reference for
  the ISO.
- [Butterbian](https://butterbian.org), by
  [Drew (JustAGuyLinux)](https://justaguylinux.com), a Debian to learn from.

Their names, logos and software belong to their respective owners.

## Use of AI

Parts of this repository were written with the help of AI tools (Claude, by
Anthropic). Every change is reviewed by a human before it is merged.

## License

[MIT](LICENSE).
