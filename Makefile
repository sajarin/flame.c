CC = gcc
CFLAGS = -O2 -Wno-bitwise-conditional-parentheses -Wno-empty-body -Wno-unsequenced
TARGET = flame
SOURCE = flame.c

$(TARGET): $(SOURCE)
	gcc -w -o flame flame.c
	./flame

clean:
	find . -type f ! -path "./.git/*" ! -name "flame.c" ! -name "incident.txt" ! -name "Makefile" ! -name "README.md" ! -name "flame.gif" -delete

.PHONY: clean flame