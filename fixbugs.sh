#! usr/bin/env bash

sed -i 's/_1.c/.c/' makefile.txt
sed -i 's/_1.h/.h/' makefile.txt

sed -i 's/utils.o: utils.c utils.h/utils.o: utils.c utils.h \n	gcc -c utils.c/' makefile.txt
sed -i 's/main.o: main.c common.h utils.h math_ops.h io.h config.h logger.h/main.o: main.c common.h utils.h math_ops.h io.h config.h logger.h \n	gcc -c main.c/' makefile.txt
sed -i 's/config.o: config.c config.h/config.o: config.c config.h \n	gcc -c config.c/' makefile.txt
sed -i "s/logger.o: logger.c logger.h/logger.o: logger.c logger.h \n	gcc -c logger.c/" makefile.txt
sed -i "s/math_ops.o: math_ops.c math_ops.h/math_ops.o: math_ops.c math_ops.h \n	gcc -c math_ops.c/" makefile.txt

sed -i 's/label/mylabel/' io.h
sed -i 's/label/mylabel/' common.h
sed -i 's/label/mylabel/' config.h
sed -i 's/label/mylabel/' logger.h
sed -i 's/label/mylabel/' math_ops.h
sed -i 's/label/mylabel/' utils.h
sed -i 's/label/mylabel/' config.c
sed -i 's/label/mylabel/' io.c
sed -i 's/label/mylabel/' logger.c
sed -i 's/label/mylabel/' main.c
sed -i 's/label/mylabel/' math_ops.c
sed -i 's/label/mylabel/' utils.c

sed -i 's/CC = gcc/#All bugs are fixed \n CC = gcc/' makefile.txt






