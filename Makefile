VASM ?= vasmm68k_mot
VERSION := $(shell cat VERSION)
# The QDOS entry branch has a fixed encoding. Relax all other branches.
ASFLAGS = -m68000 -Fbin -opt-size -opt-allbra -wfail
PROGRAMS = qlvi qlvi_rext

.PHONY: all check check-zip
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
	    echo "$$program $(VERSION) matches byte for byte"; \
	done

# QL ZIP tools may store executable metadata outside the member data.
# Compare the native payload or the complete transfer file, never just a label.
check-zip: check
	@set -eu; \
	test -f qlvi_zip || { echo "Missing qlvi_zip for QLvi $(VERSION)" >&2; exit 1; }; \
	tmp=$$(mktemp -d); trap 'rm -f "$$tmp/member" "$$tmp/native"; rmdir "$$tmp"' EXIT; \
	members=$$(unzip -Z1 qlvi_zip); \
	for program in $(PROGRAMS); do \
	    count=$$(printf '%s\n' "$$members" | grep -Eic "(^|/)$$program\$$" || :); \
	    if test "$$count" = 0 && test "$$program" = qlvi_rext; then continue; fi; \
	    test "$$count" = 1 || { echo "Expected one $$program in qlvi_zip, found $$count" >&2; exit 1; }; \
	    member=$$(printf '%s\n' "$$members" | grep -Ei "(^|/)$$program\$$"); \
	    unzip -p qlvi_zip "$$member" > "$$tmp/member"; \
	    if ! cmp -s "$$program" "$$tmp/member"; then \
	        tail -c +31 qlvi > "$$tmp/native"; \
	        if test "$$program" != qlvi || ! cmp -s "$$tmp/native" "$$tmp/member"; then \
	            echo "qlvi_zip has a different $$program than QLvi $(VERSION)" >&2; exit 1; \
	        fi; \
	    fi; \
	    echo "qlvi_zip matches $$program $(VERSION)"; \
	done
