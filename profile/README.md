<div align="center">
  <a href="https://www.psaintelligence.com/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/psaintelligence/.github/main/profile/assets/banner-dark.png?v=2">
      <img alt="PSA Intelligence — Asia-Pacific Risk Intelligence & Security Analyst Backoffice" src="https://raw.githubusercontent.com/psaintelligence/.github/main/profile/assets/banner-light.png?v=2" width="100%">
    </picture>
  </a>
</div>

<p align="center">
  <a href="https://www.psaintelligence.com/"><img alt="Website" src="https://img.shields.io/badge/Website-psaintelligence.com-10172a?style=flat-square&logo=googlechrome&logoColor=ff5400"></a>
  <a href="https://reports.psaintelligence.com/"><img alt="Reports" src="https://img.shields.io/badge/Reports-Portal-10172a?style=flat-square&logo=readthedocs&logoColor=ff5400"></a>
  <a href="https://github.com/orgs/psaintelligence/packages"><img alt="Packages" src="https://img.shields.io/badge/Packages-GHCR-10172a?style=flat-square&logo=github&logoColor=ff5400"></a>
  <a href="https://hub.docker.com/u/psaintelligence"><img alt="Docker Hub" src="https://img.shields.io/badge/Docker%20Hub-psaintelligence-10172a?style=flat-square&logo=docker&logoColor=ff5400"></a>
  <a href="https://github.com/psaintelligence/.github/blob/main/SECURITY.md"><img alt="Security Policy" src="https://img.shields.io/badge/Security-Policy-ff5400?style=flat-square&logo=shield&logoColor=ffffff"></a>
  <a href="https://www.psaintelligence.com/contact"><img alt="Contact" src="https://img.shields.io/badge/Contact-Get%20in%20Touch-10172a?style=flat-square&logo=maildotru&logoColor=ff5400"></a>
</p>

## About PSA Intelligence

**Asia-Pacific Risk Intelligence & Security Analyst Backoffice**

Analyst-verified Asia-Pacific risk intelligence, security analyst capacity (**RiskBPO™**), risk technology (**GaugeRisk™**), and in-country advisory (**Risk Assist**) — backed by 25+ years of APAC experience.

- **RiskBPO™** — APAC-based GSOC security analyst backoffice, tailored alerts, and regional publication streams ([reports.psaintelligence.com](https://reports.psaintelligence.com/)).
- **GaugeRisk™** — Governed APAC risk intelligence platform combining continuous regional signal monitoring, deterministic risk modeling, native MCP for AI agents, and enterprise GSOC APIs.
- **Risk Assist** — In-country advisory, location and travel risk assessments, integrity due diligence, and crisis response.

This organization hosts the open-source tools, hardened container images, and shared CI/CD workflows built from our risk-technology engineering.

---

## Security & Intelligence Tools

| Project | Description | Stack | Links |
| :--- | :--- | :--- | :--- |
| **[canary-scan](https://github.com/psaintelligence/canary-scan)** | Scan document dumps for canaries, trackers, web beacons, and per-recipient fingerprints without opening files in native viewers. | Python · CLI · Container | [Repo](https://github.com/psaintelligence/canary-scan) · [Docs](https://psaintelligence.github.io/canary-scan/) |
| **[impersonate-proxy](https://github.com/psaintelligence/impersonate-proxy)** | HTTP/HTTPS proxy that impersonates browser TLS/HTTP2 fingerprints using `curl_cffi`. | Python · Proxy · Container | [Repo](https://github.com/psaintelligence/impersonate-proxy) · [Docs](https://psaintelligence.github.io/impersonate-proxy/) |
| **[hibp-downloader](https://github.com/psaintelligence/hibp-downloader)** | High-speed async CLI to download, validate, and query a local copy of Have I Been Pwned password hashes. | Python · CLI | [Repo](https://github.com/psaintelligence/hibp-downloader) · [Docs](https://psaintelligence.github.io/hibp-downloader/) |
| **[env-alias](https://github.com/psaintelligence/env-alias)** | Lazy shell alias generator and ephemeral runner for loading secret-backed environment variables across common formats and vaults. | Python · CLI | [Repo](https://github.com/psaintelligence/env-alias) · [Docs](https://psaintelligence.github.io/env-alias/) |
| **[slash-slack](https://github.com/psaintelligence/slash-slack)** | Python/FastAPI framework for building Slack slash-command bots. | Python · FastAPI | [Repo](https://github.com/psaintelligence/slash-slack) |

## Hardened Container Images

Published primarily to **GitHub Container Registry** (`ghcr.io/psaintelligence/*`) with secondary mirrors on [Docker Hub](https://hub.docker.com/u/psaintelligence).

| Repository | Purpose | Image |
| :--- | :--- | :--- |
| **[docker-exiftool-web](https://github.com/psaintelligence/docker-exiftool-web)** | Client-side WebAssembly ExifTool metadata extractor served on unprivileged nginx. | `ghcr.io/psaintelligence/exiftool-web` |
| **[docker-gephi-lite](https://github.com/psaintelligence/docker-gephi-lite)** | Gephi Lite network graph visualizer with runtime `BASE_PATH` support. | `ghcr.io/psaintelligence/gephi-lite` |
| **[docker-sshamble](https://github.com/psaintelligence/docker-sshamble)** | Containerized `runZeroInc/sshamble` SSH security scanner with pre-fetched `badkeys` cache. | `ghcr.io/psaintelligence/sshamble` |
| **[docker-sshjumphost](https://github.com/psaintelligence/docker-sshjumphost)** | OpenSSH bastion / jump host supporting SSH key and User-CA authentication. | `ghcr.io/psaintelligence/sshjumphost` |
| **[docker-autossh](https://github.com/psaintelligence/docker-autossh)** | Minimal Debian AutoSSH container with `ENTRYPOINT_EXEC_*` hooks (`linux/amd64`, `linux/arm64`). | `ghcr.io/psaintelligence/autossh` |
| **[docker-diagutilshost](https://github.com/psaintelligence/docker-diagutilshost)** | Network, database, and container diagnostic toolbox on Ubuntu. | `ghcr.io/psaintelligence/diagutilshost` |
| **[docker-smtprelay-redsocks](https://github.com/psaintelligence/docker-smtprelay-redsocks)** | `grafana/smtprelay` wrapped with `redsocks` for transparent proxy SMTP relaying. | `ghcr.io/psaintelligence/smtprelay-redsocks` |
| **[docker-superset-gristapi](https://github.com/psaintelligence/docker-superset-gristapi)** | Apache Superset extended with `shillelagh-gristapi` to query Grist documents as SQL tables. | `ghcr.io/psaintelligence/superset-gristapi` |

## Shared Engineering Infrastructure

| Repository | Description | Links |
| :--- | :--- | :--- |
| **[github-workflows-public](https://github.com/psaintelligence/github-workflows-public)** | Reusable, project-agnostic GitHub Actions workflows for container publishing, Docker Hub README sync, and MkDocs documentation builds. | [Repo](https://github.com/psaintelligence/github-workflows-public) · [Docs](https://psaintelligence.github.io/github-workflows-public/) |

---

## Engineering & Supply-Chain Standards

- **Reproducible, digest-pinned builds** — Base images and GitHub Actions are pinned by immutable SHA digests and 40-character commit SHAs.
- **Vulnerability scanning & SBOMs** — Container releases run Trivy scanning (`JSON`/`SARIF`) and emit CycloneDX SBOMs as part of automated publishing.
- **Signed artifacts & provenance** — Published images include BuildKit provenance attestations, GitHub Artifact Attestations, and Sigstore Cosign keyless signatures.
- **Explicit, decoupled releases** — Semantic version tags (`vX.Y.Z+YYYYMMDDa`) publish traceable, human-readable container tags without opaque cron rebuilds.

---

<p align="center">
  <sub>
    <a href="https://github.com/psaintelligence/.github/blob/main/SECURITY.md">Security Policy</a>
    &nbsp;&middot;&nbsp;
    <a href="https://github.com/psaintelligence/.github/blob/main/CONTRIBUTING.md">Contributing</a>
    &nbsp;&middot;&nbsp;
    <a href="https://github.com/psaintelligence/.github/blob/main/SUPPORT.md">Support</a>
    &nbsp;&middot;&nbsp;
    <a href="https://www.psaintelligence.com/">psaintelligence.com</a>
    &nbsp;&middot;&nbsp;
    <a href="https://www.psaintelligence.com/contact">Contact</a>
  </sub>
</p>
