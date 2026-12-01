# Fizzy on Cloudron

This repository packages Basecamp's Fizzy for Cloudron as a community app for Cloudron 9.1 and later.

## Cloudron package files

- `CloudronManifest.json` defines the package metadata Cloudron reads.
- `CloudronVersions.json` is the release index for installable community-package versions.
- `Dockerfile.cloudron` builds the Cloudron-specific container image.
- `cloudron/start.sh` adapts the Cloudron runtime environment and boots the Rails app.

## Install on Cloudron 9.1+

In the Cloudron dashboard, open Community apps and enter:

```text
https://raw.githubusercontent.com/patattzel/fizzy-cloudron/refs/heads/main/CloudronVersions.json
```

Cloudron reads the package metadata from that public `CloudronVersions.json` URL and offers updates automatically.

For manual fallback installs, you can still install the stable package image directly:

```sh
cloudron install --image ghcr.io/patattzel/fizzy-cloudron:stable --location fizzy
```

Use `stable` or a published package version.

## Maintainer release flow

See the [release process](docs/cloudron.md#maintainer-release-process) for building the versioned image and publishing its catalog entry.

The fork’s OSS CI validates the Rails app, while `.github/workflows/publish-image.yml` validates and publishes the Cloudron package image from `Dockerfile.cloudron`.

## Runtime notes

- Cloudron provides MySQL, local storage, and sendmail through add-ons.
- Persistent application data lives under `/app/data`.
- `cloudron/start.sh` maps Cloudron environment variables into the settings Fizzy expects.
- Secrets such as `SECRET_KEY_BASE` and VAPID keys are generated under `/app/data` on first boot when not provided.

See the [Cloudron guide](docs/cloudron.md) for installation and configuration. Fizzy is distributed under the [O'Saasy License](LICENSE.md).
