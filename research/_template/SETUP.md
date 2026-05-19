# Setup

Reproducible environment for `<project name>`.

## Host requirements

- OS: <Ubuntu 24.04 / macOS 14 / ...>
- Architecture: <amd64 / arm64>
- Required tooling: <docker / qemu / etc.> with versions.

## Bootstrap

```sh
./scripts/bootstrap.sh
```

This must be idempotent. It should:

1. Create an isolated environment (venv, docker compose project, vagrant
   box, etc.).
2. Install pinned dependencies.
3. Stage fixtures from `data/`.
4. Print "READY" on success.

## Teardown

```sh
./scripts/teardown.sh
```

Leaves no residual state on the host.

## Pinned versions

| Component | Version | Source |
|-----------|---------|--------|
| _example_ | _0.0.0_ | _<url>_ |
