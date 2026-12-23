# rtcfg firmware

Prebuilt QMK firmware with the **runtime-config (rtcfg)** interface that the
[Smial](https://github.com/opcow/smial) tools (CLI + WebHID GUI) drive: tap dance, combos, key
overrides, tap-hold timing, Caps Word, Auto Shift, one-shot, debounce, and RGB
state indicators — all configurable live over USB, no reflash. See
[PORTING.md](https://github.com/opcow/smial/blob/main/PORTING.md) for how it works and [PROTOCOL.md](https://github.com/opcow/smial/blob/main/PROTOCOL.md)
for the wire protocol.

## Downloads

Prebuilt images are attached to the
[latest release](https://github.com/opcow/qmk_firmware/releases/latest); the links in the
tables below always fetch the image from it.

## Flashing

These are STM32 `.bin` images. Put the board in bootloader/DFU mode (hold **Esc**
while plugging in, or press the reset key under the spacebar / on the PCB), then
flash with [QMK Toolbox](https://github.com/qmk/qmk_toolbox) or `dfu-util`
(load address `0x08000000`). Match the **exact** variant for your board — a
mismatched image is recoverable (re-enter DFU and reflash) but won't work right.
After first flash, run **Reset keymap** once in the host app (the larger config
block shifts the stored keymap; see PROTOCOL.md → EEPROM/versioning).

## Building

From a QMK checkout of this branch (`raw-hid-config`):

```sh
qmk compile -e SKIP_VERSION=yes -kb keychron/<board>/<variant> -km rtcfg
```

`SKIP_VERSION=yes` keeps the VIA keymap across reflashes (VIA resets its stored keymap
whenever the build date changes). The shared core lives in this folder and is included by
each board's `keymaps/rtcfg/rules.mk`, except the Q1 Pro, whose `rtcfg` keymap carries its own
copy.

---

## ✅ Confirmed (hardware-tested)

Tested on real hardware and working.

| Model | Layout | Backlight | Knob | Firmware |
|-------|--------|-----------|------|----------|
| Q1 Pro | ANSI | RGB | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q1_pro_ansi_knob_rtcfg.bin) |

---

## 🧪 Experimental (compile-verified, **untested on hardware**)

Built from each board's stock layout over the shared rtcfg core and verified to
compile + link, but **not yet tested on physical hardware**. They should work,
but flash at your own risk and please report back so a board can graduate to
Confirmed. 99 images across 33 models.

### Max series

| Model | Layout | Backlight | Knob | Firmware |
|-------|--------|-----------|------|----------|
| K1 Max | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k1_max_ansi_rgb_rtcfg.bin) |
| K1 Max | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k1_max_ansi_white_rtcfg.bin) |
| K3 Max | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_max_ansi_rgb_rtcfg.bin) |
| K3 Max | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_max_ansi_white_rtcfg.bin) |
| K3 Max | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_max_iso_rgb_rtcfg.bin) |
| K3 Max | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_max_iso_white_rtcfg.bin) |
| K3 Max | JIS | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_max_jis_rgb_rtcfg.bin) |
| K3 Max | JIS | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_max_jis_white_rtcfg.bin) |
| K5 Max | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k5_max_ansi_rgb_rtcfg.bin) |
| K5 Max | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k5_max_ansi_white_rtcfg.bin) |
| K7 Max | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k7_max_ansi_rgb_rtcfg.bin) |
| K7 Max | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k7_max_ansi_white_rtcfg.bin) |
| Q1 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q1_max_ansi_encoder_rtcfg.bin) |
| Q1 Max | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q1_max_iso_encoder_rtcfg.bin) |
| Q1 Max | JIS | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q1_max_jis_encoder_rtcfg.bin) |
| Q2 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q2_max_ansi_encoder_rtcfg.bin) |
| Q2 Max | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q2_max_iso_encoder_rtcfg.bin) |
| Q3 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q3_max_ansi_encoder_rtcfg.bin) |
| Q5 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q5_max_ansi_encoder_rtcfg.bin) |
| Q6 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q6_max_ansi_encoder_rtcfg.bin) |
| Q60 Max | ANSI | — | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q60_max_ansi_rtcfg.bin) |
| Q65 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q65_max_ansi_encoder_rtcfg.bin) |
| Q8 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q8_max_ansi_encoder_rtcfg.bin) |
| V1 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_v1_max_ansi_encoder_rtcfg.bin) |
| V1 Max | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_v1_max_iso_encoder_rtcfg.bin) |
| V2 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_v2_max_ansi_encoder_rtcfg.bin) |
| V2 Max | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_v2_max_iso_encoder_rtcfg.bin) |
| V5 Max | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_v5_max_ansi_encoder_rtcfg.bin) |

### Pro series

| Model | Layout | Backlight | Knob | Firmware |
|-------|--------|-----------|------|----------|
| K1 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k1_pro_ansi_rgb_rtcfg.bin) |
| K1 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k1_pro_ansi_white_rtcfg.bin) |
| K1 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k1_pro_iso_rgb_rtcfg.bin) |
| K1 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k1_pro_iso_white_rtcfg.bin) |
| K10 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k10_pro_ansi_rgb_rtcfg.bin) |
| K10 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k10_pro_ansi_white_rtcfg.bin) |
| K10 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k10_pro_iso_rgb_rtcfg.bin) |
| K10 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k10_pro_iso_white_rtcfg.bin) |
| K10 Pro | JIS | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k10_pro_jis_rgb_rtcfg.bin) |
| K10 Pro | JIS | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k10_pro_jis_white_rtcfg.bin) |
| K11 Pro | ANSI | RGB | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k11_pro_ansi_encoder_rgb_rtcfg.bin) |
| K11 Pro | ANSI | White | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k11_pro_ansi_encoder_white_rtcfg.bin) |
| K11 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k11_pro_ansi_rgb_rtcfg.bin) |
| K11 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k11_pro_ansi_white_rtcfg.bin) |
| K13 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k13_pro_ansi_rgb_rtcfg.bin) |
| K13 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k13_pro_ansi_white_rtcfg.bin) |
| K15 Pro | ANSI | RGB | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k15_pro_ansi_encoder_rgb_rtcfg.bin) |
| K15 Pro | ANSI | White | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k15_pro_ansi_encoder_white_rtcfg.bin) |
| K2 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k2_pro_ansi_rgb_rtcfg.bin) |
| K2 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k2_pro_ansi_white_rtcfg.bin) |
| K2 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k2_pro_iso_rgb_rtcfg.bin) |
| K2 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k2_pro_iso_white_rtcfg.bin) |
| K2 Pro | JIS | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k2_pro_jis_rgb_rtcfg.bin) |
| K2 Pro | JIS | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k2_pro_jis_white_rtcfg.bin) |
| K3 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_pro_ansi_rgb_rtcfg.bin) |
| K3 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_pro_ansi_white_rtcfg.bin) |
| K3 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_pro_iso_rgb_rtcfg.bin) |
| K3 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_pro_iso_white_rtcfg.bin) |
| K3 Pro | JIS | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_pro_jis_rgb_rtcfg.bin) |
| K3 Pro | JIS | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k3_pro_jis_white_rtcfg.bin) |
| K4 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k4_pro_ansi_rgb_rtcfg.bin) |
| K4 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k4_pro_ansi_white_rtcfg.bin) |
| K4 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k4_pro_iso_rgb_rtcfg.bin) |
| K4 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k4_pro_iso_white_rtcfg.bin) |
| K5 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k5_pro_ansi_rgb_rtcfg.bin) |
| K5 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k5_pro_ansi_white_rtcfg.bin) |
| K5 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k5_pro_iso_rgb_rtcfg.bin) |
| K5 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k5_pro_iso_white_rtcfg.bin) |
| K5 Pro | JIS | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k5_pro_jis_rgb_rtcfg.bin) |
| K5 Pro | JIS | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k5_pro_jis_white_rtcfg.bin) |
| K7 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k7_pro_ansi_rgb_rtcfg.bin) |
| K7 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k7_pro_ansi_white_rtcfg.bin) |
| K7 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k7_pro_iso_rgb_rtcfg.bin) |
| K7 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k7_pro_iso_white_rtcfg.bin) |
| K8 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k8_pro_ansi_rgb_rtcfg.bin) |
| K8 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k8_pro_ansi_white_rtcfg.bin) |
| K8 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k8_pro_iso_rgb_rtcfg.bin) |
| K8 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k8_pro_iso_white_rtcfg.bin) |
| K8 Pro | JIS | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k8_pro_jis_rgb_rtcfg.bin) |
| K8 Pro | JIS | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k8_pro_jis_white_rtcfg.bin) |
| K9 Pro | ANSI | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k9_pro_ansi_rgb_rtcfg.bin) |
| K9 Pro | ANSI | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k9_pro_ansi_white_rtcfg.bin) |
| K9 Pro | ISO | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k9_pro_iso_rgb_rtcfg.bin) |
| K9 Pro | ISO | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k9_pro_iso_white_rtcfg.bin) |
| K9 Pro | JIS | RGB | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k9_pro_jis_rgb_rtcfg.bin) |
| K9 Pro | JIS | White | — | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_k9_pro_jis_white_rtcfg.bin) |
| Q14 Pro | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q14_pro_ansi_encoder_rtcfg.bin) |
| Q14 Pro | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q14_pro_iso_encoder_rtcfg.bin) |
| Q2 Pro | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q2_pro_ansi_encoder_rtcfg.bin) |
| Q2 Pro | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q2_pro_iso_encoder_rtcfg.bin) |
| Q3 Pro | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q3_pro_ansi_encoder_rtcfg.bin) |
| Q3 Pro | ANSI (SE) | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q3_pro_ansi_encoder_se_rtcfg.bin) |
| Q3 Pro | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q3_pro_iso_encoder_rtcfg.bin) |
| Q3 Pro | ISO (SE) | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q3_pro_iso_encoder_se_rtcfg.bin) |
| Q3 Pro | JIS (SE) | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q3_pro_jis_encoder_se_rtcfg.bin) |
| Q5 Pro | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q5_pro_ansi_encoder_rtcfg.bin) |
| Q5 Pro | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q5_pro_iso_encoder_rtcfg.bin) |
| Q6 Pro | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q6_pro_ansi_encoder_rtcfg.bin) |
| Q6 Pro | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q6_pro_iso_encoder_rtcfg.bin) |
| Q8 Pro | ANSI | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q8_pro_ansi_encoder_rtcfg.bin) |
| Q8 Pro | ISO | — | Yes | [`.bin`](https://github.com/opcow/qmk_firmware/releases/latest/download/keychron_q8_pro_iso_encoder_rtcfg.bin) |

---

### Not available

- **K6 Pro, K12 Pro, K14 Pro, Q4 Pro** — their 2&nbsp;KB EEPROM can't hold the
  rtcfg config block alongside the dynamic keymap.
