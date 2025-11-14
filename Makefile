# Makefile pour esme-gpio-toggle

# Compilateur par défaut
CC ?= gcc

# Flags de compilation pour libgpiod
CFLAGS += $(shell pkg-config --cflags libgpiod)
LDLIBS += $(shell pkg-config --libs libgpiod)


TARGET = esme-gpio-toggle
SRC = esme-gpio-toggle.c

# Répertoire d'installation
INSTALL_DIR ?= ./.install

# Cible par défaut : construction du programme
all: $(TARGET)

# Compilation implicite (Make utilise CC et CFLAGS)
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $@ $^ $(LDLIBS)

# Installation locale
install: $(TARGET)
	@mkdir -p $(INSTALL_DIR)/usr/bin
	cp $(TARGET) $(INSTALL_DIR)/usr/bin/

# Nettoyage
clean:
	rm -f $(TARGET) *.o

.PHONY: all install clean
