#!/usr/bin/env bash
set -euo pipefail

PLUGIN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DMS_PLUGIN_DST="${HOME}/.config/dms/plugins/blacksharkBattery"
LOCAL_BIN="${HOME}/.local/bin"

echo "==> Installing RHS (Razer Headset Studio) plugin from: ${PLUGIN_DIR}"

mkdir -p "$(dirname "${DMS_PLUGIN_DST}")" "${LOCAL_BIN}"

# Link plugin into DMS plugins directory if cloned outside it
if [ "${PLUGIN_DIR}" != "${DMS_PLUGIN_DST}" ]; then
    ln -sfn "${PLUGIN_DIR}" "${DMS_PLUGIN_DST}"
    echo "Linked plugin: ${DMS_PLUGIN_DST} -> ${PLUGIN_DIR}"
fi

# Expose CLI in ~/.local/bin (rhs-ctl primary + blackshark-ctl compatibility symlink)
chmod +x "${PLUGIN_DIR}/bin/blackshark-ctl"
ln -sfn "${PLUGIN_DIR}/bin/blackshark-ctl" "${LOCAL_BIN}/rhs-ctl"
ln -sfn "${PLUGIN_DIR}/bin/blackshark-ctl" "${LOCAL_BIN}/blackshark-ctl"
echo "Linked CLI: ${LOCAL_BIN}/rhs-ctl (alias: blackshark-ctl)"

# Bootstrap ~/.config/blackshark assets & systemd user services cleanly
"${PLUGIN_DIR}/bin/blackshark-ctl" sync || true

# Check distro dependencies and permissions
"${PLUGIN_DIR}/bin/blackshark-ctl" doctor || true

# Optional udev rules installation when --udev is passed
if [ "${1:-}" = "--udev" ]; then
    sudo cp "${PLUGIN_DIR}/assets/99-razer-blackshark.rules" /etc/udev/rules.d/99-razer-blackshark.rules
    sudo udevadm control --reload-rules
    sudo udevadm trigger
    echo "Installed udev rules into /etc/udev/rules.d/99-razer-blackshark.rules"
else
    echo
    echo "Optional (recommended for USB HID battery/EQ access without root):"
    echo "  sudo cp \"${PLUGIN_DIR}/assets/99-razer-blackshark.rules\" /etc/udev/rules.d/ && sudo udevadm control --reload-rules && sudo udevadm trigger"
fi
