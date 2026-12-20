# Contributing to PSA Intelligence Open Source

Thank you for taking the time to contribute to repositories maintained by **PSA Intelligence Pte Ltd**.

## Before You Start

- **Security issues:** Never open public issues or PRs for undisclosed vulnerabilities. See our [Security Policy](https://github.com/psaintelligence/.github/blob/main/SECURITY.md).
- **Repository-specific rules:** If the target repository includes its own `CONTRIBUTING.md`, `Makefile`, or `.agents/` guidelines, those take precedence over this default guide.
- **Code of Conduct:** All contributors are expected to follow our [Code of Conduct](https://github.com/psaintelligence/.github/blob/main/CODE_OF_CONDUCT.md).

## Workflow

1. **Fork** the target repository and create a focused branch from its default branch (`main`).
2. **Keep changes scoped** to a single fix, feature, or documentation improvement.
3. **Run local checks** before opening a pull request. Most maintained repositories expose standard `Makefile` targets such as:
   - `make lint`
   - `make typecheck` (where applicable)
   - `make test`
   - `make docs-build` (where applicable)
4. **Never commit secrets**, `.env` files, private keys, or unredacted customer/operational data.
5. **Write clear commit messages** and PR descriptions explaining *what* changed, *why*, and how you verified it.

## Licensing

By submitting a contribution to a repository under `psaintelligence`, you agree that your contribution will be licensed under the same license as that repository (see the repository's `LICENSE` file).

## Questions?

Reach out via an issue on the relevant repository or at [www.psaintelligence.com/contact](https://www.psaintelligence.com/contact).
