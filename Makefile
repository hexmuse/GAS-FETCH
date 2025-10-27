CC := gcc
SRC := src/gasfetch.s
OUT := gasfetch

.PHONY: all build clean

all: build

build:
	$(CC) -o $(OUT) $(SRC) -Wall

clean:
	rm -f $(OUT) *.o
