VASM ?= vasmm68k_mot
# Keep zero displacements and word branches unless explicitly sized in source.
ASFLAGS = -m68000 -Fbin -no-opt -wfail
PROGRAMS = qlvi qlvi_rext

.PHONY: all check
all: $(PROGRAMS)

$(PROGRAMS): %: %_asm qdos.inc Makefile
	"$(VASM)" $(ASFLAGS) -o $@.tmp $<
	mv $@.tmp $@

# Compare fresh assemblies to the current transfer files without replacing them.
check:
	@set -eu; tmp=$$(mktemp); trap 'rm -f "$$tmp"' EXIT; \
	for program in $(PROGRAMS); do \
	    "$(VASM)" $(ASFLAGS) -o "$$tmp" "$${program}_asm"; \
	    cmp "$$program" "$$tmp"; \
	    echo "$$program matches byte for byte"; \
	done
