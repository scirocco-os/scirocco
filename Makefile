ISO := iso/out/scirocco-amd64.hybrid.iso
OVMF_CODE ?= /usr/share/OVMF/OVMF_CODE_4M.fd
OVMF_VARS ?= /usr/share/OVMF/OVMF_VARS_4M.fd

.PHONY: packages iso run translations clean

packages:
	./packages/build.sh

iso: packages
	./iso/build.sh

# Only when missing: "make iso" rebuilds.
$(ISO):
	$(MAKE) iso

run: $(ISO)
	cp $(OVMF_VARS) iso/out/ovmf-vars.fd
	qemu-system-x86_64 -enable-kvm -m 4G -smp 4 -machine q35 \
		-device virtio-vga-gl -display gtk,gl=on \
		-drive if=pflash,format=raw,readonly=on,file=$(OVMF_CODE) \
		-drive if=pflash,format=raw,file=iso/out/ovmf-vars.fd \
		-cdrom $(ISO)

# Needs gettext.
translations:
	./packages/scirocco/update-translations

clean:
	rm -rf packages/out iso/out
