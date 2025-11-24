# Makefile pour esme-gpio-toggle

# Compilateur par défaut
CC ?= gcc

# Flags de compilation pour libgpiod
CFLAGS += $(shell pkg-config --cflags libgpiod)
LDLIBS += $(shell pkg-config --libs libgpiod)

# Flags de linking pour GNU_HASH
LDFLAGS += -Wl,--hash-style=gnu

# Nom du binaire et fichier source
TARGET = esme-gpio-toggle
SRC = esme-gpio-toggle.c

# Répertoire d'installation
INSTALL_DIR ?= ./.install

# Cible par défaut : construction du programme
all: $(TARGET)

# Compilation implicite
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $@ $^ $(LDLIBS) $(LDFLAGS)

# Installation locale
install: $(TARGET)
	@mkdir -p $(INSTALL_DIR)/bin
	cp $(TARGET) $(INSTALL_DIR)/bin/
	@chmod 755 $(INSTALL_DIR)/bin/$(TARGET)
	@mkdir -p $(INSTALL_DIR)/etc/init.d
	install -m 0755 esme-gpio-toggle $(INSTALL_DIR)/etc/init.d/


# Nettoyage
clean:
	rm -f $(TARGET) *.o

.PHONY: all install clean
