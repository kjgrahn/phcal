# $Id: Makefile,v 1.5 2002-06-15 12:38:35 grahn Exp $

INSTALLBASE = /usr/local

all:

install: phcal.pl phcal.1
	install -m755 phcal.pl $(INSTALLBASE)/bin/phcal
	install -m644 phcal.1 $(INSTALLBASE)/man/man1/

clean:
	true

love:
	@echo "not war?"
