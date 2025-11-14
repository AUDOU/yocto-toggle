#include <gpiod.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

#define DEFAULT_GPIO 26
#define CHIP "/dev/gpiochip0"

int main(int argc, char **argv)
{
    int gpio = DEFAULT_GPIO;

    if (argc == 3 && strcmp(argv[1], "--gpio") == 0) {
        gpio = atoi(argv[2]);
    }

    printf("Toggling GPIO %d...\n", gpio);

    struct gpiod_chip *chip = gpiod_chip_open(CHIP);
    if (!chip) {
        perror("gpiod_chip_open");
        exit(1);
    }

    struct gpiod_line *line = gpiod_chip_get_line(chip, gpio);
    if (!line) {
        perror("gpiod_chip_get_line");
        gpiod_chip_close(chip);
        exit(1);
    }

    if (gpiod_line_request_output(line, "esme-gpio-toggle", 0) < 0) {
        perror("gpiod_line_request_output");
        gpiod_line_release(line);
        gpiod_chip_close(chip);
        exit(1);
    }

    int value = 0;
    while (1) {
        value = !value;
        gpiod_line_set_value(line, value);
        sleep(1);
    }

    gpiod_line_release(line);
    gpiod_chip_close(chip);
    return 0;
}
