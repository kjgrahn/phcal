# $Id: Makefile,v 1.2 2000-07-17 11:11:31 grahn Exp $

CC = gcc
CFLAGS = -ansi

INSTALLBASE = /usr/local

all: phcal

phcal: phcal.o
	gcc -o phcal phcal.o -lfl

phcal.o: phcal.c

phcal.c: phcal.lex
	flex -8it phcal.lex > phcal.c

install: $(OUTS) phcal.1
	strip $(OUTS)
	install -m755 $(OUTS) $(INSTALLBASE)/bin/
	install -m644 phcal.1 $(INSTALLBASE)/man/man1/

clean:
	rm -f core phcal phcal.c *.o

love:
	@echo "not war?"
