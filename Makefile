.DEFAULT_GOAL := public

TYPST := typst
SRC := src/main.typ
DIST := dist
NAME := Guireg_NAEL_CV

TAGS := fullstack backend frontend java php systems
TAG ?= fullstack

PUBLIC_PDF := $(DIST)/$(NAME)-$(TAG).pdf
PRIVATE_PDF := $(DIST)/$(NAME)-$(TAG)-private.pdf

ifneq ($(words $(TAG)),1)
$(error Exactly one tag must be specified)
endif

ifeq ($(filter $(TAGS),$(TAG)),)
$(error Unknown tag "$(TAG)". Run make tags)
endif

.PHONY: public private all tags clean

public: | $(DIST)
	$(TYPST) compile --input variant=$(TAG) --input private=false $(SRC) $(PUBLIC_PDF)

private: | $(DIST)
	$(TYPST) compile --input variant=$(TAG) --input private=true $(SRC) $(PRIVATE_PDF)

all:
	@set -e; for tag in $(TAGS); do \
		$(MAKE) public TAG=$$tag; \
	done

all-private:
	@set -e; for tag in $(TAGS); do \
		$(MAKE) private TAG=$$tag; \
	done

tags:
	@printf '%s\n' $(TAGS)

$(DIST):
	mkdir -p $(DIST)

clean:
	rm -rf -- dist
