# New I2C master API only (driver/i2c_master.h from esp_driver_i2c); the legacy
# "driver" umbrella is NOT required. Upstream:
# https://github.com/georgik/esp-idf-component-io-expander-pi4ioe5v6408
idf_component_register(SRCS "esp_io_expander_pi4ioe5v6408.c" INCLUDE_DIRS "include" REQUIRES "esp_driver_i2c")
