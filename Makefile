SOURCES := $(sort $(wildcard papers/*/*.tex))
PDFS := $(SOURCES:.tex=.pdf)

.PHONY: all FORCE
all: $(PDFS)

# PDFs are tracked, so a fresh checkout can have misleading timestamps.
# Build each source in isolation and replace its PDF only after all checks pass.
$(PDFS): %.pdf: %.tex FORCE
	@set -eu; \
	echo "Building $<"; \
	work=$$(mktemp -d "$(@D)/.build.XXXXXXXX"); \
	trap 'rm -r -- "$$work"' EXIT; \
	cp "$<" "$$work/"; \
	( cd "$$work"; \
	  for pass in 1 2 3; do \
	    pdflatex -no-shell-escape -halt-on-error -file-line-error \
	      -interaction=nonstopmode "$(<F)" > build.txt 2>&1 || \
	      { tail -n 50 build.txt >&2; exit 1; }; \
	  done; \
	  if grep -Ei 'undefined (references|citations)|multiply defined|rerun to get|Label\(s\) may have changed' "$(@F:.pdf=.log)"; then \
	    echo "Unresolved references in $<" >&2; exit 1; \
	  fi; \
	  test -s "$(@F)" ); \
	mv "$$work/$(@F)" "$@"

FORCE:
