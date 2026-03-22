#!/usr/bin/env bash

set -ouex pipefail

dnf remove -y input-remapper

dnf copr enable -y avengemedia/dms
dnf config-manager setopt "*avengemedia:dms".enabled=0
dnf install -y --enable-repo="*avengemedia:dms" dms

dnf -y install niri

echo 'install_items+=" /etc/nsswitch.conf /usr/lib/passwd /usr/lib/group "' > /usr/lib/dracut/dracut.conf.d/99-nss.conf
QUALIFIED_KERNEL="$(dnf5 repoquery --installed --queryformat='%{evr}.%{arch}' "kernel${KERNEL_SUFFIX:+-${KERNEL_SUFFIX}}")"
DRACUT_NO_XATTR=1 /usr/bin/dracut --no-hostonly --kver "$QUALIFIED_KERNEL" --reproducible --zstd -v --add ostree --add fido2 -f "/usr/lib/modules/$QUALIFIED_KERNEL/initramfs.img"
