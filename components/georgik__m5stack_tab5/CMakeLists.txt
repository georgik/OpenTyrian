
# ESP-IDF 6.x: gpio/i2c/i2s/ledc/spi/sdspi come from the split esp_driver_*
# components; sdmmc_cmd.h + sd_pwr_ctrl_by_on_chip_ldo.h from sdmmc;
# esp_ldo_regulator.h from esp_hw_support. The legacy "driver" umbrella is NOT
# required (new I2C master API only).
# Upstream: https://github.com/georgik/esp-bsp (feature/m5stack-tab5-sdl3, bsp/m5stack_tab5)
idf_component_register(
    SRCS "m5stack_tab5.c"
    INCLUDE_DIRS "include"
    INCLUDE_DIRS "include/bsp"
    PRIV_INCLUDE_DIRS "priv_include"
    REQUIRES
        esp_lcd
        esp_codec_dev
        spiffs
        fatfs
        esp_lcd_ili9881c
        esp_io_expander_pi4ioe5v6408
        esp_driver_gpio
        esp_driver_i2c
        esp_driver_i2s
        esp_driver_ledc
        esp_driver_sdmmc
        esp_driver_sdspi
        esp_driver_spi
        sdmmc
        esp_hw_support
    PRIV_REQUIRES usb
)
