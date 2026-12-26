.PHONY: install check smoke-release check-public ci-tools secrets audit

GITLEAKS_VERSION = v8.30.1

# Install the exact locked dependencies, dev dependencies included.
install:
	npm ci --include=dev

# Type-check, build the client and run the test suite.
check:
	npm run check

smoke-release:
	npm run smoke:release

# Scan the whole history for content that must not be public (needs a full clone).
check-public:
	npm run check:public

# Install the pinned gitleaks into the Go bin directory.
ci-tools:
	go install github.com/zricethezav/gitleaks/v8@$(GITLEAKS_VERSION)

# Scan every commit for secrets (needs a full clone and gitleaks on PATH).
secrets:
	gitleaks git . --redact --log-opts=--all

audit:
	npm audit --audit-level=moderate
