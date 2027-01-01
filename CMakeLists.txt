# -----------------------------------------------------------------------------
# DO NOT EDIT! Automatically generated from xcdl file:
# xcdl-package.jsonc
#
# This file is part of the µOS++ project (https://micro-os-plus.github.io/).
# Copyright (c) 2021-2027 Liviu Ionescu. All rights reserved.
#
# Permission to use, copy, modify, and/or distribute this software for any
# purpose is hereby granted, under the terms of the MIT license.
#
# If a copy of the license was not distributed with this file, it can be
# obtained from https://opensource.org/licenses/mit.
#
# -----------------------------------------------------------------------------

# This file is intended to be used by applications via:
#
# `add_subdirectory("xpacks/@micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm")`
#
# This creates libraries that can be linked to a target with:
#
# ~~~
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortexm)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an385)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an386)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an500)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an505)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an547)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an555)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m0)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m0plus)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m3)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m4)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m7)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m23)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m33)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m55)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-device-qemu-cortex-m85)
# ~~~

# -----------------------------------------------------------------------------

# To access the optional functions, include the
# `cmake/micro-os-plus-build-helper.cmake` file from the
# `@micro-os-plus/build-helper` package.

if (COMMAND xpack_get_package_name_and_version)
  xpack_get_package_name_and_version (
    "${CMAKE_CURRENT_SOURCE_DIR}/package.json"
  )
  message (
    VERBOSE
    "Processing xpm package ${PACKAGE_JSON_NAME}@${PACKAGE_JSON_VERSION}..."
  )
endif ()

# -----------------------------------------------------------------------------

if (CMAKE_VERSION VERSION_LESS 3.20)
  message (
    FATAL_ERROR
      "@micro-os-plus/micro-os-plus-iii-devices-qemu-cortexm requires CMake 3.20 or later;"
      "found ${CMAKE_VERSION}"
  )
endif ()

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/command/add_library.html?highlight=interface#interface-libraries
# Interface libraries are the main targets, which consumers (like embedded
# applications) link against. It defines the public API and properties of the
# library; sources are propagated to and compiled by each consumer.
#
# When the XCDL component requests them in `cdlArtefacts`, an objects library
# and/or a static library are also defined, each built independently from the
# same public and private parts, so that the sources are compiled once for all
# the consumers, with their private settings, which do not reach them.
#
# The objects and static libraries carry no configuration of their own (the
# target options, the application configuration headers); the consumer must
# provide it to each of them that it uses (for example by prepending the
# compile options common to all its targets).

# Visibility keywords: PRIVATE applies to the target itself; INTERFACE passes
# properties up to targets that link against it; PUBLIC does both.

# -----------------------------------------------------------------------------

# The QEMU Cortex-M devices definitions.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_include_directories (
  micro-os-plus-iii-device-qemu-cortexm-public-interface INTERFACE "include"
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortexm-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEXM"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-public-interface
  INTERFACE "micro-os-plus-iii-architecture-cortexm-public-interface"
            "xpack-3rd-party-arm-cmsis-core-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_sources (
  micro-os-plus-iii-device-qemu-cortexm-private-interface
  INTERFACE "src/system-cortexm.c" "src/initialize-hardware.c"
            "src/vectors-cortexm.c" "src/exception-handlers.cpp"
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortexm-public-interface
            micro-os-plus-iii-device-qemu-cortexm-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-interface
  INTERFACE "micro-os-plus::iii-architecture-cortexm"
            "xpack-3rd-party::arm-cmsis-core-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-private-interface
  )
  xpack_display_target_lists (micro-os-plus-iii-device-qemu-cortexm-interface)
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortexm-public ALIAS
  micro-os-plus-iii-device-qemu-cortexm-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-public -> micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortexm ALIAS
  micro-os-plus-iii-device-qemu-cortexm-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm -> micro-os-plus-iii-device-qemu-cortexm-interface"
)

# -----------------------------------------------------------------------------

# The memory map of the QEMU mps2-an385 machine.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-public-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The linker scripts, in the order in which the linker reads them.
target_link_options (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-public-interface
  INTERFACE
  "-T${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps2-an385.ld"
)

# Relink the consumers when a script changes; only the Ninja and the Makefile
# generators support this.
set_property (
  TARGET
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-public-interface
  APPEND
  PROPERTY INTERFACE_LINK_DEPENDS
           "${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps2-an385.ld"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-private-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-interface
  INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-interface
  INTERFACE
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-public-interface
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-private-interface
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an385-public
  ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an385-public -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an385 ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an385 -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an385-interface"
)

# -----------------------------------------------------------------------------

# The memory map of the QEMU mps2-an386 machine.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-public-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The linker scripts, in the order in which the linker reads them.
target_link_options (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-public-interface
  INTERFACE
  "-T${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps2-an386.ld"
)

# Relink the consumers when a script changes; only the Ninja and the Makefile
# generators support this.
set_property (
  TARGET
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-public-interface
  APPEND
  PROPERTY INTERFACE_LINK_DEPENDS
           "${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps2-an386.ld"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-private-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-interface
  INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-interface
  INTERFACE
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-public-interface
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-private-interface
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an386-public
  ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an386-public -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an386 ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an386 -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an386-interface"
)

# -----------------------------------------------------------------------------

# The memory map of the QEMU mps2-an500 machine.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-public-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The linker scripts, in the order in which the linker reads them.
target_link_options (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-public-interface
  INTERFACE
  "-T${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps2-an500.ld"
)

# Relink the consumers when a script changes; only the Ninja and the Makefile
# generators support this.
set_property (
  TARGET
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-public-interface
  APPEND
  PROPERTY INTERFACE_LINK_DEPENDS
           "${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps2-an500.ld"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-private-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-interface
  INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-interface
  INTERFACE
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-public-interface
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-private-interface
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an500-public
  ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an500-public -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an500 ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an500 -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an500-interface"
)

# -----------------------------------------------------------------------------

# The memory map of the QEMU mps2-an505 machine.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-public-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The linker scripts, in the order in which the linker reads them.
target_link_options (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-public-interface
  INTERFACE
  "-T${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps2-an505.ld"
)

# Relink the consumers when a script changes; only the Ninja and the Makefile
# generators support this.
set_property (
  TARGET
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-public-interface
  APPEND
  PROPERTY INTERFACE_LINK_DEPENDS
           "${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps2-an505.ld"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-private-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-interface
  INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-interface
  INTERFACE
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-public-interface
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-private-interface
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an505-public
  ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an505-public -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an505 ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps2-an505 -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps2-an505-interface"
)

# -----------------------------------------------------------------------------

# The memory map of the QEMU mps3-an547 machine.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-public-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The linker scripts, in the order in which the linker reads them.
target_link_options (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-public-interface
  INTERFACE
  "-T${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps3-an547.ld"
)

# Relink the consumers when a script changes; only the Ninja and the Makefile
# generators support this.
set_property (
  TARGET
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-public-interface
  APPEND
  PROPERTY INTERFACE_LINK_DEPENDS
           "${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps3-an547.ld"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-private-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-interface
  INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-interface
  INTERFACE
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-public-interface
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-private-interface
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an547-public
  ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an547-public -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an547 ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an547 -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an547-interface"
)

# -----------------------------------------------------------------------------

# The memory map of the QEMU mps3-an555 machine.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-public-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The linker scripts, in the order in which the linker reads them.
target_link_options (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-public-interface
  INTERFACE
  "-T${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps3-an555.ld"
)

# Relink the consumers when a script changes; only the Ninja and the Makefile
# generators support this.
set_property (
  TARGET
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-public-interface
  APPEND
  PROPERTY INTERFACE_LINK_DEPENDS
           "${CMAKE_CURRENT_SOURCE_DIR}/linker-scripts/mem-mps3-an555.ld"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-private-interface
  INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-interface
  INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-interface
  INTERFACE
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-public-interface
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-private-interface
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an555-public
  ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an555-public -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an555 ALIAS
  micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortexm-linker-memory-mps3-an555 -> micro-os-plus-iii-device-qemu-cortexm-linker-memory-mps3-an555-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M0 core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m0-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m0-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M0"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m0-public-interface
  INTERFACE "-mcpu=cortex-m0" "-mthumb" "-mfloat-abi=soft"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m0-public-interface INTERFACE
  "-mcpu=cortex-m0" "-mthumb" "-mfloat-abi=soft"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m0-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m0-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m0-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m0-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m0-public-interface
            micro-os-plus-iii-device-qemu-cortex-m0-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m0-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m0-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m0-private-interface
  )
  xpack_display_target_lists (micro-os-plus-iii-device-qemu-cortex-m0-interface)
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m0-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m0-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m0-public -> micro-os-plus-iii-device-qemu-cortex-m0-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m0 ALIAS
  micro-os-plus-iii-device-qemu-cortex-m0-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m0 -> micro-os-plus-iii-device-qemu-cortex-m0-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M0+ core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M0PLUS"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface
  INTERFACE "-mcpu=cortex-m0plus" "-mthumb" "-mfloat-abi=soft"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface INTERFACE
  "-mcpu=cortex-m0plus" "-mthumb" "-mfloat-abi=soft"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m0plus-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m0plus-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m0plus-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface
            micro-os-plus-iii-device-qemu-cortex-m0plus-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m0plus-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m0plus-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m0plus-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m0plus-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m0plus-public -> micro-os-plus-iii-device-qemu-cortex-m0plus-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m0plus ALIAS
  micro-os-plus-iii-device-qemu-cortex-m0plus-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m0plus -> micro-os-plus-iii-device-qemu-cortex-m0plus-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M3 core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m3-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m3-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M3"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m3-public-interface
  INTERFACE "-mcpu=cortex-m3" "-mthumb" "-mfloat-abi=soft"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m3-public-interface INTERFACE
  "-mcpu=cortex-m3" "-mthumb" "-mfloat-abi=soft"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m3-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m3-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m3-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m3-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m3-public-interface
            micro-os-plus-iii-device-qemu-cortex-m3-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m3-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m3-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m3-private-interface
  )
  xpack_display_target_lists (micro-os-plus-iii-device-qemu-cortex-m3-interface)
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m3-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m3-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m3-public -> micro-os-plus-iii-device-qemu-cortex-m3-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m3 ALIAS
  micro-os-plus-iii-device-qemu-cortex-m3-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m3 -> micro-os-plus-iii-device-qemu-cortex-m3-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M4 core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m4-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m4-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M4"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m4-public-interface
  INTERFACE "-mcpu=cortex-m4" "-mthumb" "-mfpu=fpv4-sp-d16" "-mfloat-abi=hard"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m4-public-interface INTERFACE
  "-mcpu=cortex-m4" "-mthumb" "-mfpu=fpv4-sp-d16" "-mfloat-abi=hard"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m4-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m4-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m4-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m4-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m4-public-interface
            micro-os-plus-iii-device-qemu-cortex-m4-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m4-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m4-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m4-private-interface
  )
  xpack_display_target_lists (micro-os-plus-iii-device-qemu-cortex-m4-interface)
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m4-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m4-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m4-public -> micro-os-plus-iii-device-qemu-cortex-m4-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m4 ALIAS
  micro-os-plus-iii-device-qemu-cortex-m4-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m4 -> micro-os-plus-iii-device-qemu-cortex-m4-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M7 core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m7-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m7-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M7"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m7-public-interface
  INTERFACE "-mcpu=cortex-m7" "-mthumb" "-mfpu=fpv5-d16" "-mfloat-abi=hard"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m7-public-interface INTERFACE
  "-mcpu=cortex-m7" "-mthumb" "-mfpu=fpv5-d16" "-mfloat-abi=hard"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m7-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m7-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m7-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m7-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m7-public-interface
            micro-os-plus-iii-device-qemu-cortex-m7-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m7-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m7-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m7-private-interface
  )
  xpack_display_target_lists (micro-os-plus-iii-device-qemu-cortex-m7-interface)
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m7-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m7-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m7-public -> micro-os-plus-iii-device-qemu-cortex-m7-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m7 ALIAS
  micro-os-plus-iii-device-qemu-cortex-m7-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m7 -> micro-os-plus-iii-device-qemu-cortex-m7-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M23 core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m23-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m23-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M23"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m23-public-interface
  INTERFACE "-mcpu=cortex-m23" "-mthumb" "-mfloat-abi=soft"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m23-public-interface INTERFACE
  "-mcpu=cortex-m23" "-mthumb" "-mfloat-abi=soft"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m23-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m23-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m23-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m23-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m23-public-interface
            micro-os-plus-iii-device-qemu-cortex-m23-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m23-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m23-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m23-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m23-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m23-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m23-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m23-public -> micro-os-plus-iii-device-qemu-cortex-m23-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m23 ALIAS
  micro-os-plus-iii-device-qemu-cortex-m23-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m23 -> micro-os-plus-iii-device-qemu-cortex-m23-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M33 core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m33-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m33-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M33"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m33-public-interface
  INTERFACE "-mcpu=cortex-m33" "-mthumb" "-mfpu=fpv5-sp-d16" "-mfloat-abi=hard"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m33-public-interface INTERFACE
  "-mcpu=cortex-m33" "-mthumb" "-mfpu=fpv5-sp-d16" "-mfloat-abi=hard"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m33-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m33-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m33-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m33-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m33-public-interface
            micro-os-plus-iii-device-qemu-cortex-m33-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m33-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m33-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m33-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m33-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m33-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m33-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m33-public -> micro-os-plus-iii-device-qemu-cortex-m33-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m33 ALIAS
  micro-os-plus-iii-device-qemu-cortex-m33-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m33 -> micro-os-plus-iii-device-qemu-cortex-m33-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M55 core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m55-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m55-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M55"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m55-public-interface
  INTERFACE "-mcpu=cortex-m55" "-mthumb" "-mfpu=fpv5-d16" "-mfloat-abi=hard"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m55-public-interface INTERFACE
  "-mcpu=cortex-m55" "-mthumb" "-mfpu=fpv5-d16" "-mfloat-abi=hard"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m55-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m55-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m55-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m55-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m55-public-interface
            micro-os-plus-iii-device-qemu-cortex-m55-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m55-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m55-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m55-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m55-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m55-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m55-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m55-public -> micro-os-plus-iii-device-qemu-cortex-m55-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m55 ALIAS
  micro-os-plus-iii-device-qemu-cortex-m55-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m55 -> micro-os-plus-iii-device-qemu-cortex-m55-interface"
)

# -----------------------------------------------------------------------------

# The Cortex-M85 core.

# The XCDL definitions are split into two libraries, one public and one private.

# The public part: the definitions also needed by the consumers, and the
# public parts of the dependencies.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m85-public-interface INTERFACE
  EXCLUDE_FROM_ALL
)

target_compile_definitions (
  micro-os-plus-iii-device-qemu-cortex-m85-public-interface
  INTERFACE "MICRO_OS_PLUS_DEVICE_QEMU_CORTEX_M85"
)

target_compile_options (
  micro-os-plus-iii-device-qemu-cortex-m85-public-interface
  INTERFACE "-mcpu=cortex-m85" "-mthumb" "-mfloat-abi=hard"
)

target_link_options (
  micro-os-plus-iii-device-qemu-cortex-m85-public-interface INTERFACE
  "-mcpu=cortex-m85" "-mthumb" "-mfloat-abi=hard"
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m85-public-interface
  INTERFACE "micro-os-plus-iii-device-qemu-cortexm-public-interface"
)

# The private part: the sources, and the definitions used only to compile
# them.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m85-private-interface INTERFACE
  EXCLUDE_FROM_ALL
)

# The full interface library: the public and the private parts, and the full
# interface libraries of the dependencies; the sources are compiled by each
# consumer.
add_library (
  micro-os-plus-iii-device-qemu-cortex-m85-interface INTERFACE EXCLUDE_FROM_ALL
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m85-interface
  INTERFACE micro-os-plus-iii-device-qemu-cortex-m85-public-interface
            micro-os-plus-iii-device-qemu-cortex-m85-private-interface
)

target_link_libraries (
  micro-os-plus-iii-device-qemu-cortex-m85-interface
  INTERFACE "micro-os-plus::iii-device-qemu-cortexm"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m85-public-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m85-private-interface
  )
  xpack_display_target_lists (
    micro-os-plus-iii-device-qemu-cortex-m85-interface
  )
endif ()

# -----------------------------------------------------------------------------
# Aliases.

# Export an alias target using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.
# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries

add_library (
  micro-os-plus::iii-device-qemu-cortex-m85-public ALIAS
  micro-os-plus-iii-device-qemu-cortex-m85-public-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m85-public -> micro-os-plus-iii-device-qemu-cortex-m85-public-interface"
)

add_library (
  micro-os-plus::iii-device-qemu-cortex-m85 ALIAS
  micro-os-plus-iii-device-qemu-cortex-m85-interface
)
message (
  VERBOSE
  "a> micro-os-plus::iii-device-qemu-cortex-m85 -> micro-os-plus-iii-device-qemu-cortex-m85-interface"
)

# -----------------------------------------------------------------------------
