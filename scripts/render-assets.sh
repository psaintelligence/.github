#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATES_DIR="${REPO_ROOT}/assets/templates"
CHROME_BIN="${CHROME_BIN:-google-chrome}"

if ! command -v "${CHROME_BIN}" >/dev/null 2>&1; then
  echo "error: Chrome binary '${CHROME_BIN}' not found (set CHROME_BIN to override)" >&2
  exit 1
fi

render_html() {
  local html_path="$1"
  local out_path="$2"
  local width="$3"
  local height="$4"
  local query="${5:-}"
  local url="file://${html_path}"

  if [[ -n "${query}" ]]; then
    url="${url}?${query}"
  fi

  mkdir -p "$(dirname "${out_path}")"

  local tmp_profile
  tmp_profile="$(mktemp -d)"
  # Ensure temp profile is cleaned up on exit
  trap 'rm -rf "'"${tmp_profile}"'"' RETURN

  "${CHROME_BIN}" \
    --headless=new \
    --disable-gpu \
    --no-sandbox \
    --hide-scrollbars \
    --force-device-scale-factor=1 \
    --user-data-dir="${tmp_profile}" \
    --window-size="${width},${height}" \
    --screenshot="${out_path}" \
    "${url}" >/dev/null 2>&1

  if [[ ! -f "${out_path}" ]]; then
    echo "error: failed to generate ${out_path}" >&2
    exit 1
  fi

  # Verify exact dimensions (crop excess chrome if headless adds any)
  python3 - "$out_path" "$width" "$height" <<'PY'
import sys
from PIL import Image

path, target_w, target_h = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
with Image.open(path) as im:
    w, h = im.size
    if (w, h) != (target_w, target_h):
        if w >= target_w and h >= target_h:
            im.crop((0, 0, target_w, target_h)).save(path)
            print(f"rendered {path} ({target_w}x{target_h}, cropped from {w}x{h})")
        else:
            sys.exit(f"error: {path} is {w}x{h}, expected {target_w}x{target_h}")
    else:
        print(f"rendered {path} ({w}x{h})")
PY
}

urlencode() {
  python3 - "$1" <<'PY'
import sys, urllib.parse
print(urllib.parse.quote(sys.argv[1], safe=""))
PY
}

cmd="${1:-all}"
case "${cmd}" in
  banners)
    render_html "${TEMPLATES_DIR}/banner-dark.html" "${REPO_ROOT}/profile/assets/banner-dark.png" 1600 400
    render_html "${TEMPLATES_DIR}/banner-light.html" "${REPO_ROOT}/profile/assets/banner-light.png" 1600 400
    ;;
  og-template)
    render_html "${TEMPLATES_DIR}/og-template.html" "${REPO_ROOT}/assets/repository-open-graph-template.png" 1280 640
    ;;
  og)
    repo="${REPO:-}"
    desc="${DESC:-}"
    tags="${TAGS:-}"
    badge="${BADGE:-}"
    out="${OUT:-${REPO_ROOT}/assets/og-${repo}.png}"
    if [[ -z "${repo}" ]]; then
      echo "usage: REPO=<name> DESC='<description>' [TAGS='PYTHON,DOCKER'] [BADGE='OPEN SOURCE'] [OUT=<path>] $0 og" >&2
      exit 1
    fi
    query="title=$(urlencode "${repo}")"
    if [[ -n "${desc}" ]]; then
      query="${query}&desc=$(urlencode "${desc}")"
    fi
    if [[ -n "${tags}" ]]; then
      query="${query}&tags=$(urlencode "${tags}")"
    fi
    if [[ -n "${badge}" ]]; then
      query="${query}&badge=$(urlencode "${badge}")"
    fi
    render_html "${TEMPLATES_DIR}/og-template.html" "${out}" 1280 640 "${query}"
    ;;
  all)
    render_html "${TEMPLATES_DIR}/banner-dark.html" "${REPO_ROOT}/profile/assets/banner-dark.png" 1600 400
    render_html "${TEMPLATES_DIR}/banner-light.html" "${REPO_ROOT}/profile/assets/banner-light.png" 1600 400
    render_html "${TEMPLATES_DIR}/og-template.html" "${REPO_ROOT}/assets/repository-open-graph-template.png" 1280 640
    ;;
  *)
    echo "usage: $0 {banners|og-template|og|all}" >&2
    exit 1
    ;;
esac
