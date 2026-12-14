PLUGIN := felisbtbattery.so
SRC := src/felisbtbattery.c
INC := $(wildcard src/*.inc)

CC ?= gcc
PKG_CFLAGS := $(shell pkg-config --cflags ofono glib-2.0 dbus-1)
PKG_LIBS := $(shell pkg-config --libs glib-2.0 dbus-1)
PLUGIN_DIR ?= $(shell pkg-config --variable=plugindir ofono)

CFLAGS ?= -O2 -g
CFLAGS += -fPIC -Wall -Wextra -Wformat=2 -Wshadow
CPPFLAGS += $(PKG_CFLAGS)
LDFLAGS += -shared
LDLIBS += $(PKG_LIBS)

# Keep hardening active even if the SDK supplies CFLAGS/LDFLAGS.
HARDEN_CFLAGS := -fstack-protector-strong
HARDEN_LDFLAGS := -Wl,-z,relro,-z,now,-z,noexecstack
ifeq ($(filter -D_FORTIFY_SOURCE%,$(CPPFLAGS) $(CFLAGS)),)
HARDEN_CPPFLAGS := -D_FORTIFY_SOURCE=2
endif

all: $(PLUGIN)

$(PLUGIN): $(SRC) $(INC)
	$(CC) $(CPPFLAGS) $(HARDEN_CPPFLAGS) $(CFLAGS) $(HARDEN_CFLAGS) $(LDFLAGS) $(HARDEN_LDFLAGS) -o $@ $< $(LDLIBS)

install: $(PLUGIN)
	install -d $(DESTDIR)$(PLUGIN_DIR)
	install -m 0755 $(PLUGIN) $(DESTDIR)$(PLUGIN_DIR)/$(PLUGIN)

clean:
	rm -f $(PLUGIN)

.PHONY: all install clean
