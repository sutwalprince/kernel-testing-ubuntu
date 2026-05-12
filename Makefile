DISK=ubuntu24.qcow2
RAM=8096
CPUS=6
SSH_PORT=2224

all: start

start:
	qemu-system-x86_64 \
		-enable-kvm \
		-cpu host \
		-m $(RAM) \
		-smp $(CPUS) \
		-drive file=$(DISK),format=qcow2 \
		-netdev user,id=net0,hostfwd=tcp::$(SSH_PORT)-:22 \
		-device virtio-net-pci,netdev=net0

ssh:
	ssh -p $(SSH_PORT) kernel@localhost

runnewkernel: 
	qemu-system-x86_64 \
	-enable-kvm \
	-cpu host \
	-m 6G \
	-smp 4 \
	-drive file=ubuntu24.qcow2,format=qcow2,if=virtio \
	-kernel  /home/prince/Desktop/making_new_hook/linux-6.14/arch/x86/boot/bzImage \
	-initrd initrd.img-6.17.0-14-generic \
	-append "root=UUID=b06d7aba-ca1a-4985-b828-61bda69394d5 rw console=ttyS0 rootwait" \
	-nographic \
	-netdev user,id=net0,hostfwd=tcp::2224-:22 \
	-device virtio-net-pci,netdev=net0
	
guinewkernel:
	qemu-system-x86_64 \
	-enable-kvm \
	-cpu host \
	-m 6G \
	-smp 4 \
	-kernel /home/prince/Desktop/making_new_hook/linux-6.14/arch/x86/boot/bzImage \
	-initrd initrd.img-6.17.0-14-generic \
	-drive file=ubuntu24.qcow2,format=qcow2,if=virtio \
	-append "root=UUID=b06d7aba-ca1a-4985-b828-61bda69394d5 rw console=ttyS0 console=tty1 rootwait" \
	-netdev user,id=net0,hostfwd=tcp::2224-:22 \
	-device virtio-net-pci,netdev=net0 \
	-device virtio-keyboard-pci \
	-device virtio-tablet-pci \
	-vga virtio \
	-display gtk,grab-on-hover=on

