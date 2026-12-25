CC = gcc

CFLAGS = -Wall -Wextra -std=c99

PC = src/api.c src/main.c src/create.c src/destroy.c src/read_files.c \
	src/sort.c src/display.c src/save.c src/recalcul.c src/prenom.c src/endian.c
OBJ = $(PC:.c=.o)

TARGET = exec

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $^ -lm

%.o: %.c 
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	@echo "Cleaning"
	rm -f $(OBJ) $(TARGET)
	@echo "Cleaning completed"
