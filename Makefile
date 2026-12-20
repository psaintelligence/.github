.PHONY: help banners og-template og assets check

SHELL := /usr/bin/env bash

help:
	@echo "PSA Intelligence .github repository targets:"
	@echo "  make banners       Render profile/assets/banner-{dark,light}.png (1600x400)"
	@echo "  make og-template   Render assets/repository-open-graph-template.png (1280x640)"
	@echo "  make assets        Render banners and og-template"
	@echo "  make og            Render a per-repo OpenGraph card (1280x640):"
	@echo "                     make og REPO=<name> DESC=\"...\" [TAGS=\"PYTHON,DOCKER\"] [BADGE=\"OPEN SOURCE\"] [OUT=...]"
	@echo "  make check         Validate shell script, image dimensions, and YAML templates"

banners:
	@./scripts/render-assets.sh banners

og-template:
	@./scripts/render-assets.sh og-template

assets: banners og-template

og:
	@REPO="$(REPO)" DESC="$(DESC)" TAGS="$(TAGS)" BADGE="$(BADGE)" OUT="$(OUT)" ./scripts/render-assets.sh og

check:
	@if command -v shellcheck >/dev/null 2>&1; then \
		shellcheck scripts/render-assets.sh && echo "shellcheck: ok"; \
	else \
		echo "shellcheck: skipped (not installed)"; \
	fi
	@python3 -c 'import glob, sys; from PIL import Image; expected = {"profile/assets/banner-dark.png": (1600, 400), "profile/assets/banner-light.png": (1600, 400), "assets/repository-open-graph-template.png": (1280, 640)}; [sys.exit(f"error: {p} is {Image.open(p).size}, expected {w}") if Image.open(p).size != w else print(f"image ok: {p} ({w[0]}x{w[1]})") for p, w in expected.items()]'
	@python3 -c 'import glob, importlib.util, sys; spec = importlib.util.find_spec("yaml"); print("yaml: skipped (PyYAML not installed)") if not spec else (__import__("yaml") and [(__import__("yaml").safe_load(open(p, encoding="utf-8")), print(f"yaml ok: {p}")) for p in sorted(glob.glob(".github/ISSUE_TEMPLATE/*.yml"))])'
