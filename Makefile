.SILENT:

CODE_PATH = ./src/
CC = gcc
CFLAGS = 

SRCS = $(shell find $(CODE_PATH) -name '*.c')
OBJS = $(SRCS:.c=.o)
EXEC = listMaker

all: $(EXEC) run clean

$(EXEC): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

$(CODE_PATH)%.o: $(CODE_PATH)%.c
	$(CC) $(CFLAGS) -c $< -o $@

run: $(EXEC)
	valgrind --leak-check=full ./$(EXEC)

clean:
	rm -f $(OBJS) $(EXEC)

re: clean all

.PHONY: all clean re run

# --show-leak-kinds=all

