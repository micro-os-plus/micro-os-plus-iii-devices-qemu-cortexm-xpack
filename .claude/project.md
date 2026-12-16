# Project Rules — µOS++ IIIe QEMU Cortex-M

This file is owned by the project; it was created from the template
`npm-packages-helper/templates/first-time/.claude/project-liquid.md`
and is never regenerated.

`CLAUDE.md` imports this file. Put here only the rules for this
project; the rules common to all projects are generated into
`CLAUDE.md` and are changed in the `npm-packages-helper` templates.
Where a rule here contradicts `CLAUDE.md`, the rule here applies.

## Project overview

The package holds the support code of the Cortex-M devices emulated by
QEMU: startup code, vectors, and linker scripts. It is a submodule of
the µOS++ IIIe Suite (`targets/devices/qemu-cortexm`); the rules of the
suite are in its `.claude/project.md`.

- The CMake target is `micro-os-plus::iii-device-qemu-cortexm`,
  generated from `xcdl-package.jsonc`.
- The package is used by the `qemu-cortex-*` platforms of `rtos/tests`
  in the suite, which select the device with a
  `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_*` macro and a `mem-*.ld` script.
