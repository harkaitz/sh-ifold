.POSIX: # POSIX Makefile, use make,gmake,pdpmake,bmake
.SUFFIXES:
.PHONY: all clean install check

PROJECT   =ifold
VERSION   =1.0.0
PREFIX    =/usr/local
TOOLCHAINS=noarch

all:
clean:
install:
check:
## -- BLOCK:agents --
install: install-eca
install-eca:
	install -d $(DESTDIR)$(PREFIX)/share/ai
	install -m 664 pkg/eca.json $(DESTDIR)$(PREFIX)/share/ai/$(PROJECT).eca.json
## -- BLOCK:agents --
## -- BLOCK:license --
install: install-license
install-license: README.md COPYING
	install -d $(DESTDIR)$(PREFIX)/share/doc/$(PROJECT)
	install -c -m 644 README.md COPYING $(DESTDIR)$(PREFIX)/share/doc/$(PROJECT)
## -- BLOCK:license --
## -- BLOCK:sh --
install: install-sh
install-sh:
	install -d $(DESTDIR)$(PREFIX)/bin
	install -c -m 755 bin/ifold $(DESTDIR)$(PREFIX)/bin
## -- BLOCK:sh --
