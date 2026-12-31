# Apprise API for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/apprise-api-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/apprise-api-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18136/badge)](https://www.bestpractices.dev/projects/18136)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fapprise-api%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fapprise-api%2Fsupply-chain.json)](https://github.com/dgcosenza/apprise-api-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fapprise-api%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/apprise-api-docker?label=version&logo=github)](https://github.com/dgcosenza/apprise-api-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/apprise-api-docker?label=released&logo=github)](https://github.com/dgcosenza/apprise-api-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/apprise-api-docker?logo=github)](https://github.com/dgcosenza/apprise-api-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/apprise-api?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/apprise-api)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/apprise-api/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/apprise-api)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/pkgs/container/apprise-api)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/apprise-api-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/caronc/apprise-api/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/apprise-api-docker?logo=github)](https://github.com/dgcosenza/apprise-api-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Apprise API](https://github.com/caronc/apprise-api) — unified push notification gateway supporting 100+ services over a lightweight REST API. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/apprise-api`](https://hub.docker.com/r/dgcosenza/apprise-api)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/apprise-api`](https://github.com/dgcosenza/apprise-api-docker/pkgs/container/apprise-api) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/apprise-api`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/apprise-api-docker`](https://github.com/dgcosenza/apprise-api-docker)
- **Upstream Application:** [`caronc/apprise-api`](https://github.com/caronc/apprise-api) (`MIT`)

---

## Overview

`dgcosenza/apprise-api` builds official tagged releases of Apprise API on Debian 13's security-maintained Python 3.13 + `nginx-light` + Gunicorn (`gevent`) for `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER apprise` (`1000:1000`) under `tini`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Zero runtime package manager bloat:** `pip`, `setuptools`, `wheel`, and build toolchains are stripped out of the final runtime image.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Apprise API | `2.5.0` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 90.3 MB, arm64: 90.3 MB` |
| Last verified build (UTC) | `2026-12-31` |
| Published multi-arch digest | `dgcosenza/apprise-api@sha256:7dcc5870420178e6daf8b83c415b82a82532883f16f79d78233e41c5e7c36826` |
| GHCR mirror | `ghcr.io/dgcosenza/apprise-api@sha256:7dcc5870420178e6daf8b83c415b82a82532883f16f79d78233e41c5e7c36826` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/apprise-api@sha256:7dcc5870420178e6daf8b83c415b82a82532883f16f79d78233e41c5e7c36826` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (32 upstream-unfixed) |

**Recent upstream changes:**
- With v2.5.0, **Apprise API is officially becoming Apprise Server!** :tada:
- The new branding better reflects what the project has evolved into. While the REST API remains a core component, Apprise Server has grown to offer a web interface, notification...
- This release introduces **Nudges**, extending the existing reminder functionality by allowing notifications to be scheduled before and/or after a reminder occurs. Want to receiv...
- The URL Builder has also received improvements to its field validation, along with a more intuitive reminder editing experience.
- This release complements [Apprise v2.5.0](https://github.com/caronc/apprise/releases/tag/v2.5.0), bringing the total number of supported notification services to **224**! :rocket:

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-113351`, `CVE-2026-115506`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-12064` (+22 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/apprise-api`), **GHCR** (`ghcr.io/dgcosenza/apprise-api`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/apprise-api`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/apprise-api-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `2.4.0-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `2.4.0`) | Moving | Latest Debian 13 rebuild of that Apprise API release. |
| `2` | Moving | Latest verified Apprise API 2.x build. |
| `latest` | Moving | Latest verified Apprise API build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays — see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/apprise-api:2.4.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/apprise-api:2.4.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/apprise-api:2.4.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`/status` + `/` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`/status` + `/` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name apprise-api \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:uid=1000,gid=1000,mode=1777,size=64m \
  --tmpfs /dev/shm:uid=1000,gid=1000,mode=1777,size=64m \
  -v apprise_config:/config \
  -v apprise_attach:/attach \
  -p 127.0.0.1:8000:8000 \
  dgcosenza/apprise-api:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/apprise-api-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8000/tcp` | HTTP REST API & Web UI | Apprise API (`/notify`, `/status`, `/`) |
| `/config` | Owner `apprise:apprise` (`1000:1000`) | Persistent notification configuration keys |
| `/attach` | Owner `apprise:apprise` (`1000:1000`) | Temporary attachment staging directory |
| `/plugin` | Owner `apprise:apprise` (`1000:1000`) | Optional custom Apprise plugins |

### Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `APPRISE_STATEFUL_MODE` | `hash` | Persistence mode (`disabled`, `hash`, `simple`) |
| `APPRISE_WORKER_COUNT` | `2` | Number of Gunicorn gevent workers |
| `APPRISE_BASE_URL` | *(unset)* | Optional subpath prefix when reverse-proxied |
| `STRICT_MODE` | `no` | Enable stricter NGINX rate-limiting configuration |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=25s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8000/status"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/apprise-api-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/apprise-api:latest

gh attestation verify oci://ghcr.io/dgcosenza/apprise-api:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/apprise-api-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/apprise-api-docker.git
cd apprise-api-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/apprise-api:local \
  .

./tests/smoke.sh dgcosenza/apprise-api:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/apprise-api-docker/blob/main/LICENSE) — copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (Apprise API):** `MIT` — see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/apprise-api-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/caronc/apprise-api/blob/master/LICENSE).
