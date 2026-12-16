| Directory / Path | Type | Purpose / Description | Real Examples from Vaio |
| --- | --- | --- | --- |
| **`/`** | Directory | Root directory. Starting point of the entire filesystem hierarchy. | `/` |
| **`/bin`** | Symlink (`-> usr/bin`) | Essential user command binaries required for system boot and single-user mode. | `/usr/bin/bash` |
| **`/boot`** | Directory | System boot loader files, GRUB configuration, and Linux kernels. | `/boot/vmlinuz-6.12.113+deb13-amd64` |
| **`/dev`** | Directory | Special device files representing physical and virtual hardware. | `/dev/sda1`, `/dev/tty`, `/dev/null` |
| **`/etc`** | Directory | System-wide configuration files for applications and services. | `/etc/fstab`, `/etc/ssh/sshd_config`, `/etc/apt/sources.list` |
| **`/home`** | Directory | Home directories for regular system users. | `/home/user_vaio`, `/home/labuser`, `/home/admin` |
| **`/lib`** | Symlink (`-> usr/lib`) | Essential shared libraries required by binaries in `/bin` and `/sbin`. | `/usr/lib/x86_64-linux-gnu` |
| **`/media`** | Directory | Mount points for removable media (USB drives, CD-ROMs). | `/media/cdrom0` |
| **`/mnt`** | Directory | Temporary mount point for manually mounting filesystems. | `/mnt` |
| **`/opt`** | Directory | Optional add-on application software packages. | `/opt/containerd` |
| **`/proc`** | Virtual Directory | Virtual filesystem exposing real-time kernel and process information. | `/proc/cpuinfo`, `/proc/meminfo`, `/proc/1` |
| **`/root`** | Directory | Home directory for the root superuser. | `/root` |
| **`/run`** | Directory | Volatile runtime data describing system state since boot (PIDs, sockets). | `/run/docker.sock`, `/run/sshd.pid` |
| **`/sbin`** | Symlink (`-> usr/sbin`) | System administration binaries reserved for superuser maintenance. | `/usr/sbin/fdisk` |
| **`/srv`** | Directory | Site-specific data served by this system (web servers, FTP). | `/srv` |
| **`/sys`** | Virtual Directory | Virtual filesystem exposing kernel-managed devices and drivers. | `/sys/block`, `/sys/bus` |
| **`/tmp`** | Directory | Temporary storage space cleared automatically on reboot. | `/tmp/systemd-private-...` |
| **`/usr`** | Directory | Secondary hierarchy for user binaries, documentation, and shared files. | `/usr/bin/git`, `/usr/share/doc` |
| **`/var`** | Directory | Variable data files expected to grow over time (logs, caches, spools). | `/var/log/syslog`, `/var/cache/apt` |
| **`/vmlinuz`** | Symlink | Symbolic link pointing to the current default bootable Linux kernel. | `vmlinuz -> boot/vmlinuz-6.12.113+deb13-amd64` |

---
