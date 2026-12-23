VIA_ENABLE = yes
# Pick MAC_BASE/WIN_BASE from the USB host fingerprint (see keymap.c). The
# physical Mac/Win switch remains a manual override and the fallback.
OS_DETECTION_ENABLE = yes

# Build with SKIP_VERSION so the VIA keymap survives reflashing:
#   qmk compile -e SKIP_VERSION=yes -kb keychron/q1_pro/ansi_knob -km rtcfg
# VIA treats its stored keymap as valid only if the firmware build date matches,
# so every normal build resets it. SKIP_VERSION fixes the date at 1970-01-01.
# It has to be given on the command line: build_keyboard.mk reads it before
# including any rules.mk, so setting it in this file has no effect.
# LTO_ENABLE = yes
# CONSOLE_ENABLE = yes
TAP_DANCE_ENABLE = yes
CAPS_WORD_ENABLE = yes
COMBO_ENABLE = yes
KEY_OVERRIDE_ENABLE = yes
# TAPPING_TERM_PER_KEY is a C macro, not a make feature flag: setting it as
# `TAPPING_TERM_PER_KEY = yes` here does nothing, and QMK then ignores
# get_tapping_term() and uses the compile-time TAPPING_TERM (200 ms).
OPT_DEFS += -DTAPPING_TERM_PER_KEY
AUTO_SHIFT_ENABLE = yes
KEY_LOCK_ENABLE = yes
DEBOUNCE_TYPE = custom
SRC += debounce_rt.c
# BACKLIGHT_ENABLE = yes
# RGBLIGHT_ENABLE = yes
# COMMAND_ENABLE = yes
