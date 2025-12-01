#All bugs are fixed 
CC = gcc
CFLAGS = -Wall -Wextra -Werror

OBJ = main.o utils.o math_ops.o io.o config.o logger.o

all: program

program: $(OBJ)
	$(CC) $(CFLAGS) -o program $(OBJ)

main.o: main.c common.h utils.h math_ops.h io.h config.h logger.h 
	gcc -c main.c
utils.o: utils.c utils.h 
	gcc -c utils.c
math_ops.o: math_ops.c math_ops.h 
	gcc -c math_ops.c
config.o: config.c config.h 
	gcc -c config.c
logger.o: logger.c logger.h 
	gcc -c logger.c

clean:
	rm -f *.o program
