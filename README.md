# RHS — Razer Headset Studio

DankMaterialShell (DMS) widget and settings suite for **Razer BlackShark** and **Razer Kraken** headsets on Linux (PipeWire + WirePlumber + EasyEffects).

## Features

- **Battery & Status Monitor**: 2.4 GHz HyperSpeed HID, USB-C wired, UPower / sysfs battery, charging alerts, and compact DankBar pill.
- **Hardware & Studio Audio Engine**:
  - 10-band onboard DSP EQ (BlackShark V2 HS / V2 Pro 2023)
  - 64-bit Studio Parametric/Graphic EQ via EasyEffects (`+15 dB` Bass Boost, Voice Clarity, Sound Normalization)
  - Auto-priority routing for dual-endpoint DACs (`Game` over `Chat` on Kraken Tournament Edition) and custom `audio-target` selection
- **7.1 Virtual Surround**: PipeWire HeSuVi convolver filter-chain with 8 bundled HRIR profiles (`razer_thx`, `gsx`, `atmos`, `dtshx`, `sbx100`, `cmss`, `waves`, `sonic`).
- **Microphone DSP & Sidetone**: Post-DSP loopback sidetone, RNNoise noise suppression, Voice Gate, Autogain, and 10-band mic EQ.
- **Razer Chroma RGB** *(optional via `openrazer-daemon` + `python-dbus`)*: Spectrum, Wave, Static, Breathing, Off, and brightness control.
- **11 Languages**: Auto-detected from system locale (`en`, `ru`, `uk`, `de`, `zh_CN`, `es`, `pt_BR`, `pl`, `fr`, `ja`, `ko`, `tr`).

## Supported Headsets

- **Razer BlackShark**: V2 HyperSpeed (`0565` / `056E`), V2 Pro 2023 (`0555` / `0556`), V2 Pro PS (`1014`), V2 Pro 2020 (`0528`), V2 USB Sound Card (`0529`), BT & 3.5mm Analog.
- **Razer Kraken**: 7.1 V2 (`0510`), Tournament Edition (`0520`), Ultimate (`0527`), V3 X (`0537`), USB/BT Kraken & Kitty variants (automatic `"kraken"` detection).

## Dependencies

- `python3`, `pipewire`, `wireplumber`, `pactl` (`pipewire-pulse` / `pulseaudio-utils`), `easyeffects` (native v7/v8 or Flatpak `com.github.wwmm.easyeffects`)
- Optional for Chroma RGB: `openrazer-daemon`, `python-dbus`
- Built-in diagnostics: run `rhs-ctl doctor` (or `blackshark-ctl doctor`) or open DMS Plugin Settings (automatically shows a distro-specific install / `udev` command if any dependency is missing)

## Installation

### Via DMS Plugin Store
Install **RHS** (`blacksharkBattery`) directly from DankMaterialShell Plugins, then add the widget to DankBar. All CLI tools, HRIR assets, and systemd user services live inside the plugin directory and initialize automatically on first run.

### Via Git
```bash
git clone https://github.com/Vasa2/razer-headset-studio.git ~/.config/dms/plugins/blacksharkBattery
cd ~/.config/dms/plugins/blacksharkBattery
./install.sh
```

To allow non-root USB HID access (required for BlackShark hardware battery/EQ/LED/sleep control), install the bundled udev rules:
```bash
./install.sh --udev
```

To use the CLI from your terminal, ensure `~/.local/bin` is in your `$PATH` (`./install.sh` links both `rhs-ctl` and `blackshark-ctl` there automatically).

## License

Licensed under the [GNU General Public License v3.0 (GPL-3.0)](LICENSE).
