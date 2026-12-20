# Security Policy

PSA Intelligence Pte Ltd takes the security of our open-source software and container images seriously.

## Reporting a Vulnerability

**Please do not report undisclosed security vulnerabilities through public GitHub issues, pull requests, or discussions.**

Instead, please report them through one of the following private channels:

1. **GitHub Private Vulnerability Reporting (preferred):** Open the affected repository's **Security** tab and select **Report a vulnerability** (if enabled on that repository).
2. **PSA Intelligence Contact Form:** Submit a report via [www.psaintelligence.com/contact](https://www.psaintelligence.com/contact) with the subject `Security Vulnerability Report`.

Please include:

- The repository name, version/tag, or container image digest affected.
- A clear description of the vulnerability and its potential impact.
- Minimal reproduction steps or a proof-of-concept, if available.
- Any suggested remediation or workaround.

## What to Expect

- We aim to acknowledge receipt of vulnerability reports within **5 business days**.
- We will evaluate the report, keep you informed as we investigate, and coordinate a fix and disclosure timeline when appropriate.
- Security fixes for maintained repositories are released on the latest supported version / image tag.

## Supply-Chain Verification

Maintained container images published to `ghcr.io/psaintelligence/*` include BuildKit provenance attestations, CycloneDX SBOMs, and Sigstore Cosign keyless signatures. For details on our shared build and release pipeline, see [psaintelligence/github-workflows-public](https://github.com/psaintelligence/github-workflows-public).
