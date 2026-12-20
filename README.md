# `psaintelligence/.github`

Organization-wide profile, visual brand templates, and default community health files for **[PSA Intelligence Pte Ltd](https://github.com/psaintelligence)**.

GitHub automatically applies files in this special public repository across the organization:

| Path | Purpose |
| :--- | :--- |
| `profile/README.md` | Public organization landing page shown at [github.com/psaintelligence](https://github.com/psaintelligence). |
| `profile/assets/banner-{dark,light}.png` | Theme-aware hero banners (`1600×400`) rendered inside `profile/README.md`. |
| `assets/repository-open-graph-template.png` | Default Social Preview template (`1280×640`) for repository OpenGraph cards. |
| `assets/templates/*.html` | Reproducible HTML/CSS source templates using official PSA Intelligence branding (`#10172a` / `#ff5400`). |
| `SECURITY.md` | Default security & vulnerability disclosure policy inherited by repos without their own. |
| `SUPPORT.md` | Default support guide. |
| `CONTRIBUTING.md` | Default contribution guidelines. |
| `CODE_OF_CONDUCT.md` | Default Contributor Covenant v2.1 code of conduct. |
| `.github/ISSUE_TEMPLATE/` | Default YAML issue forms (`bug_report.yml`, `feature_request.yml`, `config.yml`). |
| `.github/PULL_REQUEST_TEMPLATE.md` | Default pull request template. |

## Regenerating Visual Assets

Requires headless Google Chrome (`google-chrome`, override with `CHROME_BIN`) and Python 3 with Pillow (`PIL`).

```bash
# Regenerate dark & light org banners (1600x400)
make banners

# Regenerate the default OpenGraph template (1280x640)
make og-template

# Regenerate everything
make assets

# Validate shell script, image dimensions, and YAML issue forms
make check
```

## Generating Per-Repository Social Preview Images

Upload the generated `1280×640` PNG under **Repository → Settings → General → Social preview**.

```bash
make og \
  REPO=canary-scan \
  DESC="Scan document dumps for canaries, trackers, web beacons, and per-recipient fingerprints." \
  TAGS="PYTHON,CLI,DOCKER,SECURITY" \
  OUT=/tmp/canary-scan-og.png
```

Optional overrides:
- `BADGE="CONTAINER IMAGE"` (defaults to `OPEN SOURCE`)
- `OUT=<path>` (defaults to `assets/og-<REPO>.png`)

## Note on Banner URLs

`profile/README.md` references the banners via absolute `https://raw.githubusercontent.com/psaintelligence/.github/main/profile/assets/...` URLs inside a `<picture>` element (`prefers-color-scheme: dark` with light fallback) so images render reliably on the organization overview page.
