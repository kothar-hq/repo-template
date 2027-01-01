.PHONY: lint lint-md lint-md-fix adr-validate test

lint: lint-md

lint-md:
	npx -y markdownlint-cli@0.50.0 --dot '**/*.md'

lint-md-fix:
	npx -y markdownlint-cli@0.50.0 --dot --fix '**/*.md'

# Needs a clone of https://github.com/kothar-hq/adr-governance, next to this one unless ADR_GOVERNANCE says otherwise.
# CI runs the version that .github/workflows/adr-governance.yml pins.
ADR_GOVERNANCE ?= ../adr-governance
adr-validate:
	pwsh -NoProfile -File $(ADR_GOVERNANCE)/scripts/Test-Adr.ps1

test:
	@echo "No tests configured; add language-specific test targets."
