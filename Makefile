.PHONY: install uninstall install-all validate providers

PROVIDER ?= cursor
SCOPE ?= global

install:
	@./scripts/install.sh --provider $(PROVIDER) --scope $(SCOPE)

install-all:
	@./scripts/install.sh --all --scope $(SCOPE)

uninstall:
	@./scripts/uninstall.sh --provider $(PROVIDER) --scope $(SCOPE)

uninstall-all:
	@./scripts/uninstall.sh --all --scope $(SCOPE)

validate:
	@./scripts/validate.sh

providers:
	@./scripts/install.sh --help