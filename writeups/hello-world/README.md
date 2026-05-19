# Hello, World — pipeline proof

This is the placeholder writeup. Its only job is to prove the publishing
pipeline ships end to end. It also doubles as the template every real
writeup should follow.

Canonical source lives here. The version under
`docs/writeups/hello-world.md` is rendered identically by MkDocs; for the
template we keep one copy in `writeups/` and one symlink into `docs/`.

## Threat or capability

We are not demonstrating a threat in this writeup. We are demonstrating that
the **publishing pipeline** can take a markdown file from this repo and
produce a static HTML page deployed on the public internet, with no human
intervention beyond a `git push`.

That capability matters because every research project we do is gated by it.

## Setup

```sh
git clone <this-repo> mata-faca-lab
cd mata-faca-lab
make bootstrap
make serve
```

Then open <http://127.0.0.1:8000/writeups/hello-world/>.

The full success criterion: the same file rendered by `mkdocs build` is
what GitHub Pages serves at the public URL. No transformations, no
runtime, no JavaScript build step.

## Demonstration

`make build` produces `site/writeups/hello-world/index.html`. The bytes in
that file are what GitHub Pages publishes after the `Deploy site` action
runs.

```sh
make build && ls site/writeups/hello-world/
```

## Generalization

Every research writeup that follows will use this exact shape:

1. **Threat or capability** — what we're studying and why it matters now.
2. **Setup** — environment, pinned versions, single-command bootstrap.
3. **Demonstration** — working PoC, captured output, recorded session.
4. **Generalization** — class of issue, scope, who else is affected.
5. **Limit & honesty** — what we did not test, what assumptions hold.
6. **Defensive counterpart** — detection and mitigation guidance.

## Limit & honesty

- This writeup does not test any real software for vulnerabilities.
- The pipeline is tested only on the maintainer's macOS + Linux CI; we have
  not tested on Windows hosts without WSL.

## Defensive counterpart

Not applicable for a pipeline-proof artifact. Future writeups will fill this
section with detection rules, mitigations, and configuration guidance.
