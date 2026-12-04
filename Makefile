# Use a system binary if one exists (CI, Homebrew, ~/.local/bin), otherwise the local binary in this repo.
# Recursive (=) so binaries installed by *-install are picked up by later recipes.
TAILWIND = $(shell command -v tailwindcss 2>/dev/null || echo ./tailwindcss)
HUGO = $(shell command -v hugo 2>/dev/null || echo ./hugo)
OPEN := $(shell command -v xdg-open 2>/dev/null || echo open)

.PHONY: deps start build hugo-install tailwind-install tailwind-download watch tailwind-build cv dev-cv

# Install dependencies (only once)
deps:
	npm install

# Install Hugo if none is available: Homebrew on macOS, release binary into the repo on Linux
hugo-install:
	@if command -v hugo >/dev/null 2>&1 || [ -x ./hugo ]; then \
		exit 0; \
	fi; \
	case "$$(uname -s)-$$(uname -m)" in \
		Darwin-*) \
			if command -v brew >/dev/null 2>&1; then brew install hugo; exit $$?; fi; \
			echo "Hugo is required: https://gohugo.io/installation/"; exit 1 ;; \
		Linux-aarch64|Linux-arm64) platform="linux-arm64" ;; \
		Linux-x86_64) platform="linux-amd64" ;; \
		*) echo "Unsupported platform: $$(uname -s) $$(uname -m)"; exit 1 ;; \
	esac; \
	version=$$(curl -fsSLI -o /dev/null -w '%{url_effective}' \
		https://github.com/gohugoio/hugo/releases/latest | sed 's#.*/v##'); \
	echo "Installing Hugo extended $$version for $$platform..."; \
	curl -fsSL \
		"https://github.com/gohugoio/hugo/releases/download/v$$version/hugo_extended_$${version}_$$platform.tar.gz" \
		| tar -xz hugo; \
	chmod +x ./hugo

# Download Tailwind CSS if none is available in PATH or locally
tailwind-install:
	@if command -v tailwindcss >/dev/null 2>&1 || [ -x ./tailwindcss ]; then \
		exit 0; \
	fi; \
	case "$$(uname -s)-$$(uname -m)" in \
		Darwin-arm64) platform="macos-arm64" ;; \
		Darwin-x86_64) platform="macos-x64" ;; \
		Linux-aarch64|Linux-arm64) platform="linux-arm64" ;; \
		Linux-x86_64) platform="linux-x64" ;; \
		*) echo "Unsupported platform: $$(uname -s) $$(uname -m)"; exit 1 ;; \
	esac; \
	echo "Installing Tailwind CSS for $$platform..."; \
	curl -fsSL \
		-o ./tailwindcss \
		"https://github.com/tailwindlabs/tailwindcss/releases/latest/download/tailwindcss-$$platform"; \
	chmod +x ./tailwindcss

# Start Hugo server (including drafts) and watch Tailwind CSS for changes
start: hugo-install tailwind-build
	$(HUGO) server -D --poll 500ms & \
	(sleep 2 && $(OPEN) http://localhost:1313/) & \
	$(TAILWIND) -i ./assets/css/tailwind.css \
		-o ./static/css/tailwind.css --watch

# Build production site with minification
build: hugo-install
	HUGO_ENVIRONMENT=production $(HUGO) --minify

# Backwards-compatible alias
tailwind-download: tailwind-install

# Watch for CSS changes and rebuild automatically
watch: tailwind-install
	$(TAILWIND) -i ./assets/css/tailwind.css \
		-o ./static/css/tailwind.css --watch

# Build Tailwind CSS for production (minified)
tailwind-build: tailwind-install
	$(TAILWIND) -i ./assets/css/tailwind.css \
		-o ./static/css/tailwind.css --minify

# Generate PDF from a live site using the external script
cv: deps
	# Replace URL and filename as needed
	node cv.mjs https://www.v01.io/pages/services/ cv.pdf

# Generate PDF from local development site
dev-cv: deps
	node cv.mjs http://localhost:1313/pages/services/ dev-cv.pdf
