#
# Makefile
#
# Copyright (c) 2010--2025 Jörgen Grahn
# All rights reserved.

SHELL=/bin/bash
INSTALLBASE=/usr/local
CXXFLAGS=-Wall -Wextra -pedantic -std=c++17 -g -Os
CPPFLAGS=
ARFLAGS=rTP

.PHONY: all
all: phcal
all: test/test

.PHONY: install
install: phcal phcal.1
	install -d $(INSTALLBASE)/{bin,man/man1}
	install -m755 phcal $(INSTALLBASE)/bin/
	install -m644 phcal.1 $(INSTALLBASE)/man/man1/

libcal.a: stack.o
libcal.a: number.o
libcal.a: operator.o
libcal.a: input.o
libcal.a: error.o
libcal.a: files...o
	$(AR) $(ARFLAGS) $@ $^

phcal: phcal.o libcal.a
	$(CXX) $(CXXFLAGS) -o $@ phcal.o -L. -lcal

# tests

.PHONY: check checkv
check: test/test
	./test/test
checkv: test/test
	valgrind -q ./test/test -v

test/test: test/test.o libtest.a libcal.a
	$(CXX) $(CXXFLAGS) -o $@ test/test.o -L. -ltest -lcal

test/test.cc: libtest.a
	orchis -o $@ $^

libtest.a: test/operator.o
libtest.a: test/number.o
libtest.a: test/input.o
libtest.a: test/files.o
	$(AR) $(ARFLAGS) $@ $^

test/%.o: CPPFLAGS+=-I.

# other

.PHONY: tags TAGS
tags: TAGS
TAGS:
	ctags --exclude='test' -eR . --extra=q

.PHONY: clean
clean:
	$(RM) phcal
	$(RM) {,test/}*.o
	$(RM) lib*.a
	$(RM) test/{test.cc,test}
	$(RM) TAGS
	$(RM) -r dep/

love:
	@echo "not war?"

$(shell mkdir -p dep/test)
DEPFLAGS=-MT $@ -MMD -MP -MF dep/$*.Td
COMPILE.cc=$(CXX) $(DEPFLAGS) $(CXXFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c

%.o: %.cc
	$(COMPILE.cc) $(OUTPUT_OPTION) $<
	@mv dep/$*.{Td,d}

dep/%.d: ;
dep/test/%.d: ;
-include dep/*.d
-include dep/test/*.d
