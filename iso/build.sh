#!/usr/bin/env bash
#
# Builds the ISO in a privileged container, on a copy of this directory, with
# the scirocco-* packages from packages/out/: only the ISO comes back, in
# iso/out/.
#
# CONTAINER_ENGINE  docker (default) or podman
# BUILDER_IMAGE     default debian:trixie
# CACHE_VOLUME      default scirocco-lb-cache

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
output_dir="${script_dir}/out"
packages_dir="$(dirname "${script_dir}")/packages/out"

container_engine="${CONTAINER_ENGINE:-docker}"
builder_image="${BUILDER_IMAGE:-debian:trixie}"
cache_volume="${CACHE_VOLUME:-scirocco-lb-cache}"

if ! compgen -G "${packages_dir}/scirocco-*.deb" > /dev/null; then
	echo "No scirocco-* packages in ${packages_dir}: run packages/build.sh first." >&2
	exit 1
fi

mkdir -p "${output_dir}"

# Expanded inside the container.
# shellcheck disable=SC2016
build_script='
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install --yes --no-install-recommends live-build

mkdir -p /work
cp -a /src/auto /src/config /work/
cd /work
mkdir -p config/packages.chroot
cp /packages/scirocco-*.deb config/packages.chroot/

# The live boot menu uses the GRUB theme of scirocco-branding.
dpkg-deb --extract /packages/scirocco-branding_*.deb /tmp/branding
mkdir -p config/bootloaders/grub-pc/live-theme
cp /tmp/branding/usr/share/grub/themes/scirocco/* config/bootloaders/grub-pc/live-theme/

ln -s /cache cache
lb config
lb build

cp scirocco-amd64.hybrid.iso /out/
chown "${HOST_UID}:${HOST_GID}" /out/scirocco-amd64.hybrid.iso
'

"${container_engine}" run --rm --privileged \
	--env HOST_UID="$(id -u)" \
	--env HOST_GID="$(id -g)" \
	--volume "${script_dir}:/src:ro" \
	--volume "${packages_dir}:/packages:ro" \
	--volume "${output_dir}:/out" \
	--volume "${cache_volume}:/cache" \
	"${builder_image}" \
	bash -c "${build_script}"

echo "ISO: ${output_dir}/scirocco-amd64.hybrid.iso"
