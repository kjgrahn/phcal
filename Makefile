# $Id: Makefile,v 1.1 1998-01-12 20:42:29 grahn Exp $

CC = gcc
CFLAGS =
# CFLAGS = -ansi -Wall 

all: phcal

phcal: phcal.c
	gcc -o phcal phcal.c -lfl

phcal.c: phcal.lex
	flex -8it phcal.lex > phcal.c

clean:
	rm -f core phcal phcal.c
