# AGENTS.md

Guidance for AI coding agents working in this repository. See the [README](./README.md) for what the project is.

## Stack

- Vite + React, plain CSS. No UI framework.
- Yarn 4 via corepack (`corepack enable`). Don't use npm or pnpm, and don't commit other lockfiles.
- The default branch is `master`.

## Commands

| Command          | What it does                                         |
| ---------------- | ---------------------------------------------------- |
| `make dev`       | Install deps and start the dev server on :3000       |
| `make fmt`       | Check formatting with Prettier (also run in CI)      |
| `make fmt.write` | Format `./src`                                       |
| `make package`   | Build `release/site.tar.gz` and its SHA-256 checksum |
| `make build`     | Build the Docker image                               |

Run `make fmt.write` before committing. The pre-commit hook and CI both fail on unformatted code.

## Conventions

- Conventional commit messages (`feat:`, `fix:`, `docs:`, `chore(deps):`, ...).
- Changes land on `master` through pull requests, which are squash merged.
- WiFi details must never leave the browser: no network requests, analytics or tracking.
- Translations live in `src/translations.js`. Missing keys fall back to English, so a new label only needs an English string. Credit new languages in the README table.

## Publishing

There are two ways this project gets published:

- **Every push to `master`** builds the Docker image and pushes `bndw/wifi-card:latest` and `bndw/wifi-card:<short-sha>` to Docker Hub. Merging a PR publishes it.
- **Pushing a `vX.Y.Z` tag** creates a GitHub release with the static build (`site.tar.gz` and `site.tar.gz.sha256`) attached, and pushes `bndw/wifi-card:X.Y.Z` to Docker Hub. It doesn't move `:latest`.

## Releases

The git tag is the only record of the version. There's no version in `package.json`, so don't add one.

- Versions follow [semver](https://semver.org): `vMAJOR.MINOR.PATCH`.
  - **Patch:** bug fixes and translation fixes.
  - **Minor:** new features, options or languages.
  - **Major:** changes that break self-hosters, such as removing a feature or changing the release asset layout.
- Cut a release only for user-facing changes. Dependency bumps, docs and CI changes don't need one on their own.
- Tag a commit that's already on `master` and has passed CI:

  ```sh
  git fetch origin
  git tag -a vX.Y.Z origin/master -m "vX.Y.Z"
  git push origin vX.Y.Z
  ```

- Then check that the `release` and `ci` workflow runs passed, that the release has both assets, and that `bndw/wifi-card:X.Y.Z` is on Docker Hub.

**Agents: never create or push a tag unless the maintainer explicitly asks for that release.** A tag publishes a public release that people download. Suggesting a release is fine; cutting one isn't.
