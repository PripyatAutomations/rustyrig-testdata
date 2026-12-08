# Reproducible audio fixtures for RustyRig receive-only decoders.
.DEFAULT_GOAL := all
PYTHON ?= python3
PREFIX ?= /usr
FIXTURE_DIR ?= $(PREFIX)/share/rustyrig/testdata/recordings
GENERATOR_DIR ?= $(PREFIX)/share/rustyrig/testdata/tools
.PHONY: all test install clean deb
all:
	@:

test:
	@tmp=$$(mktemp -d); trap 'rm -rf "$$tmp"' EXIT; \
	$(PYTHON) tools/generate-modem-testdata.py "$$tmp"; \
	$(PYTHON) -c 'import glob,sys,wave; a=glob.glob(sys.argv[1]+"/*.wav"); assert len(a)>=12,len(a); [(__import__("wave").open(f).getframerate()==16000) or sys.exit(1) for f in a]' "$$tmp"

install:
	$(PYTHON) tools/generate-modem-testdata.py "$(DESTDIR)$(FIXTURE_DIR)"
	install -Dm644 tools/generate-modem-testdata.py "$(DESTDIR)$(GENERATOR_DIR)/generate-modem-testdata.py"

clean:
	@:

deb:
	dpkg-buildpackage -b -us -uc
	sh debian/clean-generated.sh

.PHONY: distclean debclean
distclean: clean debclean

debclean:
	sh debian/clean-generated.sh
