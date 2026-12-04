.DEFAULT_GOAL := help

.PHONY: help sync-html check-html

help:  ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}'

sync-html:  ## Refresh the explorer template embedded in each SDK
	@scripts/sync-explorer.sh

check-html:  ## Check that all embedded copies match docs/explorer.html
	@scripts/sync-explorer.sh --check
