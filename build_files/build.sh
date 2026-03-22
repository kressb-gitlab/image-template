#!/usr/bin/env bash

set -ouex pipefail

dnf remove -y input-remapper

dnf copr enable -y avengemedia/dms
dnf config-manager setopt "*avengemedia:dms".enabled=0
dnf install -y --enable-repo="*avengemedia:dms" dms

dnf -y install niri
