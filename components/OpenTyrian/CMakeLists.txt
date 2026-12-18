# Board-specific BSP dependency for SD card support (file.c)
# NOTE: must be unconditional - the IDF 6.x configdep build system resolves
# component include dirs from a dependency pass that runs before sdkconfig
# conditions are visible; a conditional REQUIRES entry is silently dropped.
set(board_bsp_req "georgik__m5stack_tab5")

idf_component_register(
    SRCS
        "tyrian2.c"
        "opentyr.c"
        "xmas.c"
        "musmast.c"
        "animlib.c"
        "network.c"
        "sprite.c"
        "game_menu.c"
        "palette.c"
        "mouse.c"
        "varz.c"
        "starlib.c"
        "shots.c"
        "editship.c"
        "opl.c"
        "nortvars.c"
        "sndmast.c"
        "vga256d.c"
        "lds_play.c"
        "video.c"
        "keyboard.c"
        "vga_palette.c"
        "mainint.c"
        "backgrnd.c"
        "font.c"
        "arg_parse.c"
        "menus.c"
        "fonthand.c"
        "setup.c"
        "helptext.c"
        "video_scale_hqNx.c"
        "pcxmast.c"
        "destruct.c"
        "lvlmast.c"
        "pcxload.c"
        "config.c"
        "mtrand.c"
        "params.c"
        "nortsong.c"
        "jukebox.c"
        "file.c"
        "joystick.c"
        "config_file.c"
        "lvllib.c"
        "video_scale.c"
        "episodes.c"
        "scroller.c"
        "picload.c"
        "sizebuf.c"
        "player.c"
        "std_support.c"
        "loudness.c"
    INCLUDE_DIRS "."
    REQUIRES georgik__sdl fatfs littlefs usb usb_host_hid vfs esp_driver_sdspi esp_driver_sdmmc sdmmc georgik__sdl_audio ${board_bsp_req}
)

# Reduce warning level for now
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -w") # Disable all warnings temporarily
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -w") # Disable all warnings temporarily
