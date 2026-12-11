SOURCE_DATE_EPOCH ?= $(shell git log -1 --format=%ct)
export SOURCE_DATE_EPOCH

.DEFAULT_GOAL := public

TYPST := typst
SRC := src/main.typ
DIST := dist
NAME := Guireg_NAEL_CV

TAGS := $(shell ./scripts/tags.sh)
ifneq ($(.SHELLSTATUS),0)
$(error Failed to load variants from YAML)
endif
TAG ?= fullstack

PUBLIC_PDF := $(DIST)/$(NAME)-$(TAG).pdf
PRIVATE_PDF := $(DIST)/$(NAME)-$(TAG)-private.pdf

ifneq ($(words $(TAG)),1)
$(error Exactly one tag must be specified)
endif

ifeq ($(filter $(TAGS),$(TAG)),)
$(error Unknown tag "$(TAG)". Run make tags)
endif

COMPOSE := docker compose -f deploy/compose.yaml

.PHONY: public private all all-private tags clean check check-private check-all image up down logs status smoke image-context image-from-pdfs

image: all
	$(MAKE) image-from-pdfs

image-from-pdfs: image-context
	docker buildx build --load -f deploy/Dockerfile -t cv:local $(DIST)/image-context

image-context:
	./scripts/check-ats.sh $(foreach tag,$(TAGS),$(DIST)/$(NAME)-$(tag).pdf)
	rm -rf -- $(DIST)/image-context
	mkdir -p $(DIST)/image-context
	cp $(foreach tag,$(TAGS),$(DIST)/$(NAME)-$(tag).pdf) $(DIST)/image-context/
	cp deploy/nginx.conf $(DIST)/image-context/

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
	@./scripts/tags.sh

check: public
	./scripts/check-ats.sh $(PUBLIC_PDF)

check-private: private
	./scripts/check-ats.sh $(PRIVATE_PDF)

check-all: all
	./scripts/check-ats.sh $(foreach tag,$(TAGS),$(DIST)/$(NAME)-$(tag).pdf)

.PHONY: check-reproducible

check-reproducible: check-all
	@set -e; \
	manifest=$$(mktemp); \
	trap 'rm -f "$$manifest"' EXIT; \
	sha256sum $(foreach tag,$(TAGS),$(DIST)/$(NAME)-$(tag).pdf) > "$$manifest"; \
	$(MAKE) all; \
	sha256sum -c "$$manifest"

$(DIST):
	mkdir -p $(DIST)

clean:
	rm -rf -- dist


up: image
	$(COMPOSE) up -d --wait

down:
	$(COMPOSE) down

logs:
	$(COMPOSE) logs -f

status:
	$(COMPOSE) ps

smoke: up
	./scripts/smoke-test.sh
