# First Virtual Machine-KVM/libvirt

## 1. Objective

Install KVM, libvirt and virt-manager on a Linux host and create the first virtual machine.

## 2. Host Environment
- Hardware: Lenovo IdeaPad Slim 3
- Operating System: Ubuntu
- CPU virtualization: Intel VT-x
- Hypervisor: KVM
- Management: libvirt
- GUI: virt-manager

## 3. Installation
Commands:
```bash
sudo apt update
sudo apt install qemu-kvm libvirt-daemon-system virt-manager
sudo usermod -aG libvirt,kvm $USER
```

## 4. Verification 
Commands:
```bash
ls -l /dev/kvm # Check KVM device permissions
groups # Verify libvirt & kvm group membership
virsh list --all # Check connection to system VMs (qemu:///system)
systemctl status libvirtd # Ensure libvirt service is running
```

Here we can view the following:

- User permissions
- libvirt service running and virsh connection
- KVM device

## 5. Virtual Machine configuration
| Resource | Value |
|---|---|
| Name | debian-vm01 |
| OS | Debian 13 |
| RAM | 2048 MB |
| CPU | 2 vCPU |
| Disk | 20 GB |
| Format | qcow2 |
| Network | NAT |

## 6. Lessons Learned

- Understanding the relationship between KVM, QEMU and libvirt.
- Managing Linux user permissions and groups.
- Creating and administering virtual machines.
- Diagnosing virtualization issues using systemctl, journalctl and virsh.
