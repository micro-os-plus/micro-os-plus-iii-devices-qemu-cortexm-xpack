[![GitHub package.json version](https://img.shields.io/github/package-json/v/micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack)](https://github.com/micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack/blob/xpack/package.json)
[![GitHub tag (latest by date)](https://img.shields.io/github/v/tag/micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack)](https://github.com/micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack/tags/)
[![license](https://img.shields.io/github/license/micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack)](https://github.com/micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack/blob/xpack/LICENSE)

# A source code library with the µOS++ IIIe QEMU Cortex-M devices (an xpm/npm package)

This project provides the support code for Cortex-M devices emulated by QEMU, like startup code, linker scripts, etc.

The open-source project is hosted on GitHub as
[micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack](https://github.com/micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack).

## Maintainer info

This page is addressed to developers who plan to include this source
library into their own projects.

For maintainer info, please see the
[README-MAINTAINER](maintenance/docs/README-MAINTAINER.md) file.

## Install

As a source code library, this project can be integrated into another project
in the traditional way,
by either copying the relevant files into the target project, or by linking
the entire project as a Git submodule.

However, the workflow can be further automated and the most convenient way is
to **add it as a dependency** to the project via **xpm**.

### Install with xpm/npm

Along with the source files, this project also includes a
`package.json` file with the metadata that allows it to be identified as an
**xpm/npm** package that can be installed automatically as a dependency.

#### Prerequisites

A recent [xpm](https://xpack.github.io/xpm/),
which is a portable [Node.js](https://nodejs.org/) command line application
that complements [npm](https://docs.npmjs.com)
with several extra features specific to
**C/C++ projects**.

It is recommended to install/update to the latest version with:

```sh
npm install --global xpm@latest
```

For details please follow the instructions in the
[xPack install](https://xpack.github.io/install/) page.

Warning: Be sure **xpm** is not installed with administrative/root rights.

#### xpm

This source code library can be installed as a sub-folder below `xpacks` with:

```sh
cd my-project
xpm init # Add a package.json if not already present

xpm install github:micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack#v2.1.0 --save-dev --copy

ls -l xpacks/@micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm
```

Note: On Windows use `dir` and back-slashes.

#### npm

The package can also be installed with [npm](https://docs.npmjs.com)
or related, but the content will end in the `node_modules` folder,
along with JavaScript code;
therefore it is recommended to install C/C++ packages via **xpm**.

### Add as a Git submodule

If, for any reason, xpm/npm are not available, it is always possible
to manually copy the relevant files into the target
project. However, this will need extra maintenance to keep the
project up to date.

A more convenient
solution is to link the entire project as a **Git submodule**,
for example below an `xpacks` folder:

```sh
cd my-project
git init # Unless already a Git project
mkdir -p xpacks

git submodule add https://github.com/micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm-xpack.git \
  xpacks/@micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm
```

## Branches

Apart from the unused `master` branch, there are two active branches:

- `xpack`, with the latest stable version (default)
- `xpack-development`, with the current development version

All development is done in the `xpack-development` branch, and contributions via
Pull Requests should be directed to this branch.

When new releases are published, the `xpack-development` branch is merged
into `xpack`.

## Developer info

### Overview

The package provides the startup code, the interrupt vectors, the
exception handlers, and the linker scripts of the Cortex-M devices
emulated by QEMU (Cortex-M0, M0+, M3, M4, M7, M33, M55, and M85).

### Upgrading from 1.x

Version 2.0.0 depends on the CMake targets
`micro-os-plus::iii-architecture-cortexm` (the Cortex-M port 2.0.0) and
`xpack-3rd-party::arm-cmsis-core-cortexm`, which the project must
provide. The `micro-os-plus::iii-device-qemu-cortexm` target of this
package is unchanged.

### Status

The **micro-os-plus-iii-devices-qemu-cortexm** source library is fully functional
and is used when building tests for µOS++ IIIe.

### Build & integration info

The project is written in C/C++ and it is expected
to be used in C and C++ projects.

The source code was compiled with GCC and clang (on macOS,
GNU/Linux and Windows), and should be warning free.

To ease the integration of this package into user projects, there
are already made CMake configuration files (see below).

For other build systems, consider the following details:

#### Include folders

The following folders should be passed to the compiler during the build:

- `include`

#### Source files

The source files to be added to the build are:

- `src/exception-handlers.cpp`
- `src/initialize-hardware.c`
- `src/system-cortexm.c`
- `src/vectors-cortexm.c`

#### Preprocessor definitions

One of the following, to select the device:

- `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M0`
- `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M0PLUS`
- `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M3`
- `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M4`
- `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M7`
- `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M33`
- `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M55`
- `MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M85`

#### Compiler options

- `-std=c++20` or higher for C++ sources
- `-mcpu=cortex-m85`, for the Cortex-M85, is not known to GCC 12 and earlier

The CMake libraries of the cores set the processor options themselves,
both to compile and to link, and the consumers do not add them: `soft`
float for the Cortex-M0, M0+, M3, and M23, and `hard` float for the
Cortex-M4, M7, M33, M55, and M85. The `-mcpu=cortex-m85` option is not
known to GCC 12 and earlier.

#### Linker scripts

Link the memory map of the emulated board, followed by the sections of
the Cortex-M architecture package:

- `micro-os-plus::iii-device-qemu-cortexm-linker-memory-<machine>`, with
  `<machine>` one of `mps2-an385`, `mps2-an386`, `mps2-an500`,
  `mps2-an505`, `mps3-an547`, or `mps3-an555`;
- `micro-os-plus::iii-architecture-cortexm-linker-sections`.

**The order is important:** list the memory map before the sections, for
example in `target_link_libraries()`, or in the XCDL `dependencies`:

```cmake
target_link_libraries(your-target PRIVATE
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an386  # First.
  micro-os-plus::iii-architecture-cortexm-linker-sections          # Second.
)
```

For the other ways of achieving the order, and those which fail, see
"Linker scripts" in the `README.md` of the Cortex-M architecture package.

The `linker-scripts/sections-flash.ld` file of this package is kept for
the applications which pass the scripts to the linker themselves.

The vector table is placed in the `VECTORS` region, which each memory map
defines: an alias of `FLASH` for the MPS2 boards, and the ITCM for the
MPS3 ones, whose code is in the SRAM. An application with its own memory
map must define this region too, for example with
`REGION_ALIAS ("VECTORS", FLASH)`.

#### Dependencies

- the µOS++ IIIe Cortex-M port,
  `@micro-os-plus/micro-os-plus-iii-architecture-cortexm`
  (the CMake target `micro-os-plus::iii-architecture-cortexm`);
- the Arm CMSIS Core headers, `@xpack-3rd-party/arm-cmsis-core`
  (the CMake target `xpack-3rd-party::arm-cmsis-core-cortexm`); the
  Cortex-M85 requires CMSIS 5.9.0 or later, which provides `core_cm85.h`.

#### CMake

To integrate the **micro-os-plus-iii-devices-qemu-cortexm** source library
into a CMake application,
add this folder to the build:

```cmake
add_subdirectory("xpacks/@micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm")
```

The result is an interface library that can be added as an application
dependency with:

```cmake
target_link_libraries(your-target PRIVATE

  micro-os-plus::iii-device-qemu-cortexm
)
```

### Examples

- none

### Known problems

- the Cortex-M85 requires the `mps3-an555` machine, available in QEMU 11.2 or
  later; the tests do not have a platform for it yet

## License

Unless otherwise stated, the content is released under the terms of the
[MIT License](https://opensource.org/licenses/mit/),
with all rights reserved to
[Liviu Ionescu](https://github.com/ilg-ul).
