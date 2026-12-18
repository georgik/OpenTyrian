# OpenTyrian — M5Stack Tab5 (self-contained ESP-IDF project).
#
# espbrew-node layout: this board folder is a complete ESP-IDF project. The
# generic components (game engine, SDL BSP abstraction, audio, the board BSPs)
# live in the repo-root components/ directory and are referenced through
# EXTRA_COMPONENT_DIRS. The target is pinned in sdkconfig.defaults, so no
# `idf.py set-target` step is needed and there is no shared sdkconfig to switch.
#
# Build with:
#     idf.py -C boards/m5stack-tab5 build
# (or tools/build.sh m5stack-tab5).
cmake_minimum_required(VERSION 3.16)

# Trim the build to the minimal set: main + the game engine and whatever they
# depend on (the board BSP is pulled in via georgik__sdl_bsp's Kconfig-driven
# PRIV_REQUIRES and main/idf_component.yml matches).
set(COMPONENTS
    main
    OpenTyrian
)

# Generic, board-independent components shared by every board project.
set(EXTRA_COMPONENT_DIRS "${CMAKE_CURRENT_LIST_DIR}/../../components")

include($ENV{IDF_PATH}/tools/cmake/project.cmake)
project(esp32-open-tyrian)

# Game-data storage partition image (littlefs) built from the shared root data/
# directory. The path is relative to this CMakeLists (boards/<name>/), so
# ../../data resolves to the repository-root data/ directory.
littlefs_create_partition_image(storage ../../data FLASH_IN_PROJECT)