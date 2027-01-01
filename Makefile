CC := gcc
CFLAGS := -Wall -Wextra

TARGET := app
SRCS := $(wildcard src/*.c)
HEADERS := $(wildcard src/*.h)

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SRCS) $(HEADERS)
	$(CC) $(CFLAGS) $(SRCS) -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET)
