# $Id: Makefile,v 1.4 2002-03-02 21:55:25 grahn Exp $

INSTALLBASE = /usr/local

install: phcal.pl phcal.1
	install -m755 phcal.pl $(INSTALLBASE)/bin/phcal
	install -m644 phcal.1 $(INSTALLBASE)/man/man1/

clean:
	true

love:
	@echo "not war?"
