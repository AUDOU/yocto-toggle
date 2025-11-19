# Makefile pour esme-gpio-toggle

# Compilateur par défaut
CC ?= gcc

# Flags de compilation pour libgpiod
CFLAGS += $(shell pkg-config --cflags libgpiod)
LDLIBS += $(shell pkg-config --libs libgpiod)

# Nom du binaire et fichier source
TARGET = esme-gpio-toggle
SRC = esme-gpio-toggle.c

# Répertoire d'installation
INSTALL_DIR ?= ./.install

# Cible par défaut : construction du programme
all: $(TARGET)

# Compilation implicite
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $@ $^ $(LDLIBS)

# Installation locale
install: $(TARGET)
	@mkdir -p $(INSTALL_DIR)/usr/bin
	cp $(TARGET) $(INSTALL_DIR)/usr/bin/
	@mkdir -p $(INSTALL_DIR)/etc/init.d
	install -m 0755 esme-gpio26-toggle $(INSTALL_DIR)/etc/init.d/esme-gpio26-toggle

# Nettoyage
clean:
	rm -f $(TARGET) *.o

.PHONY: all install clean

