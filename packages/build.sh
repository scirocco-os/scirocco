#!/usr/bin/env bash
#
# Builds the scirocco source package and its .deb files in a container, into
# packages/out/.
#
# CONTAINER_ENGINE  docker (default) or podman
# BUILDER_IMAGE     default debian:trixie

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
output_dir="${script_dir}/out"

container_engine="${CONTAINER_ENGINE:-docker}"
builder_image="${BUILDER_IMAGE:-debian:trixie}"

rm -rf "${output_dir}"
mkdir -p "${output_dir}"

# Expanded inside the container.
# shellcheck disable=SC2016
build_script='
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install --yes --no-install-recommends build-essential lintian

mkdir -p /work
cp -a /src/scirocco /work/
cd /work/scirocco
apt-get build-dep --yes --no-install-recommends ./

dpkg-buildpackage --unsigned-source --unsigned-changes
lintian ../*.changes

cp ../scirocco_* ../scirocco-*.deb /out/
chown "${HOST_UID}:${HOST_GID}" /out/*
'

"${container_engine}" run --rm \
	--env HOST_UID="$(id -u)" \
	--env HOST_GID="$(id -g)" \
	--volume "${script_dir}:/src:ro" \
	--volume "${output_dir}:/out" \
	"${builder_image}" \
	bash -c "${build_script}"

ls "${output_dir}"
