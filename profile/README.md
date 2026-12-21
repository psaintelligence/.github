<div align="center">
  <a href="https://www.psaintelligence.com/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/psaintelligence/.github/main/profile/assets/banner-dark.png?v=3">
      <img alt="PSA Intelligence — Risk Technologies, Risk Intelligence, Risk Management" src="https://raw.githubusercontent.com/psaintelligence/.github/main/profile/assets/banner-light.png?v=3" width="100%">
    </picture>
  </a>
</div>

<p align="center">
  <a href="https://www.psaintelligence.com/"><img alt="Website" src="https://img.shields.io/badge/Website-psaintelligence.com-10172a?style=flat-square&logo=googlechrome&logoColor=ff5400"></a>
  <a href="https://github.com/orgs/psaintelligence/packages"><img alt="Packages" src="https://img.shields.io/badge/Packages-GHCR-10172a?style=flat-square&logo=github&logoColor=ff5400"></a>
  <a href="https://hub.docker.com/u/psaintelligence"><img alt="Docker Hub" src="https://img.shields.io/badge/Docker%20Hub-psaintelligence-10172a?style=flat-square&logo=docker&logoColor=ff5400"></a>
  <a href="https://github.com/psaintelligence/.github/blob/main/SECURITY.md"><img alt="Security Policy" src="https://img.shields.io/badge/Security-Policy-ff5400?style=flat-square&logo=shield&logoColor=ffffff"></a>
</p>

## About PSA Intelligence

**Risk Technologies, Risk Intelligence, Risk Management**

Analyst-verified Asia-Pacific risk intelligence, security analyst capacity (**RiskBPO™**), risk technology (**GaugeRisk™**), and in-country advisory (**Risk Assist**) — backed by 25+ years of APAC experience.

- **RiskBPO™** — APAC-based GSOC security analyst backoffice, tailored alerts, and regional publication streams ([reports.psaintelligence.com](https://reports.psaintelligence.com/)).
- **GaugeRisk™** — Governed APAC risk intelligence platform combining continuous regional signal monitoring, deterministic risk modeling, native MCP for AI agents, and enterprise GSOC APIs.
- **Risk Assist** — In-country advisory, location and travel risk assessments, integrity due diligence, and crisis response.

This organization hosts the open-source tools, hardened container images, and shared CI/CD workflows built from our risk-technology engineering.

---

## Tools

| Source | Description | Links |
| :--- | :--- | :--- |
| **[canary-scan](https://github.com/psaintelligence/canary-scan)** | Scan document dumps for canaries, trackers, web beacons, and per-recipient fingerprints without opening files in native viewers. | [Docs](https://psaintelligence.github.io/canary-scan/) |
| **[impersonate-proxy](https://github.com/psaintelligence/impersonate-proxy)** | HTTP/HTTPS proxy that impersonates browser TLS/HTTP2 fingerprints using `curl_cffi`. | [Docs](https://psaintelligence.github.io/impersonate-proxy/) |
| **[hibp-downloader](https://github.com/psaintelligence/hibp-downloader)** | High-speed async CLI to download, validate, and query a local copy of Have I Been Pwned password hashes. | [Docs](https://psaintelligence.github.io/hibp-downloader/) |
| **[env-alias](https://github.com/psaintelligence/env-alias)** | Lazy shell alias generator and ephemeral runner for loading secret-backed environment variables across common formats and vaults. | [Docs](https://psaintelligence.github.io/env-alias/) |
| **[hlid](https://github.com/psaintelligence/hlid)** | Human-readable, lexicographically sortable UUID-compatible identifier with optional HMAC-SHA256 signing. | [Docs](https://psaintelligence.github.io/hlid/) |
| **[slash-slacker](https://github.com/psaintelligence/slash-slacker)** | Python/FastAPI framework for building Slack slash-command bots. | [Docs](https://psaintelligence.github.io/slash-slacker/) |
| **[whoami-startpage](https://github.com/psaintelligence/whoami-startpage)** | Session health-check web app reporting IP, geolocation, TLS fingerprint, and browser observables. | [Docs](https://psaintelligence.github.io/whoami-startpage/) |

## Container Images

Published primarily to **GitHub Container Registry** (`ghcr.io/psaintelligence/*`) with secondary mirrors at [Docker Hub](https://hub.docker.com/u/psaintelligence).

| Source | Description | Links |
| :--- | :--- | :--- |
| **[docker-exiftool-web](https://github.com/psaintelligence/docker-exiftool-web)** | Client-side WebAssembly ExifTool metadata extractor served on unprivileged nginx. | [Repo](https://github.com/psaintelligence/docker-exiftool-web/pkgs/container/exiftool-web) |
| **[docker-gephi-lite](https://github.com/psaintelligence/docker-gephi-lite)** | Gephi Lite network graph visualizer with runtime `BASE_PATH` support. | [Repo](https://github.com/psaintelligence/docker-gephi-lite/pkgs/container/gephi-lite) |
| **[docker-sshamble](https://github.com/psaintelligence/docker-sshamble)** | Containerized `runZeroInc/sshamble` SSH security scanner with pre-fetched `badkeys` cache. | [Repo](https://github.com/psaintelligence/docker-sshamble/pkgs/container/sshamble) |
| **[docker-sshjumphost](https://github.com/psaintelligence/docker-sshjumphost)** | OpenSSH bastion / jump host supporting SSH key and User-CA authentication. | [Repo](https://github.com/psaintelligence/docker-sshjumphost/pkgs/container/sshjumphost) |
| **[docker-autossh](https://github.com/psaintelligence/docker-autossh)** | Minimal Debian AutoSSH container with `ENTRYPOINT_EXEC_*` hooks (`linux/amd64`, `linux/arm64`). | [Repo](https://github.com/psaintelligence/docker-autossh/pkgs/container/autossh) |
| **[docker-diagutilshost](https://github.com/psaintelligence/docker-diagutilshost)** | Network, database, and container diagnostic toolbox on Ubuntu. | [Repo](https://github.com/psaintelligence/docker-diagutilshost/pkgs/container/diagutilshost) |
| **[docker-smtprelay-redsocks](https://github.com/psaintelligence/docker-smtprelay-redsocks)** | `grafana/smtprelay` wrapped with `redsocks` for transparent proxy SMTP relaying. | [Repo](https://github.com/psaintelligence/docker-smtprelay-redsocks/pkgs/container/smtprelay-redsocks) |
| **[docker-superset-gristapi](https://github.com/psaintelligence/docker-superset-gristapi)** | Apache Superset extended with `shillelagh-gristapi` to query Grist documents as SQL tables. | [Repo](https://github.com/psaintelligence/docker-superset-gristapi/pkgs/container/superset-gristapi) |

## Shared

| Source | Description | Links |
| :--- | :--- | :--- |
| **[github-workflows-public](https://github.com/psaintelligence/github-workflows-public)** | Reusable, project-agnostic GitHub Actions workflows for container publishing, Python test/build/release, Python security scanning, Docker Hub README sync, and Zensical documentation builds. | [Docs](https://psaintelligence.github.io/github-workflows-public/) |

