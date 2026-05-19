# Mata Faca — Research Lab

Security research, education, and evangelism. This repo is the lab and the
publishing surface.

## Repo layout

```text
research/   Long-running research projects (one dir per project).
tools/      Reusable utilities, harnesses, and PoCs we maintain.
writeups/   Source markdown for each published writeup. Mirrored into docs/writeups/.
scripts/    Bootstrapping, build, and operational scripts.
docs/       MkDocs content root. Most files here are symlinks into writeups/.
.github/    CI workflows (build + deploy to GitHub Pages).
```

Every research project lives in its own directory under `research/<slug>/` with
a top-level `README.md`, a `SETUP.md`, and a `make`-style or `scripts/` entry
point so a stranger can rebuild the environment from scratch.

## Bootstrap (under 10 minutes)

Requires Python 3.10+ and `make`. On macOS, the system Python or any Homebrew
Python works.

```sh
git clone <this-repo> mata-faca-lab
cd mata-faca-lab
make bootstrap   # creates .venv, installs pinned deps, sets up pre-commit
make serve       # starts local MkDocs at http://127.0.0.1:8000
```

That's it. No Node, no global installs, no system packages beyond Python and
git.

## Publishing

Push to `main` and a GitHub Action builds the site and deploys to GitHub
Pages. The published surface lives at
`https://<org>.github.io/mata-faca-lab/` (or a custom domain wired through
`docs/CNAME`).

## Conventions

- **Pinned deps.** `requirements.txt` is hash-pinned via `pip-compile`. No
  unpinned installs.
- **No secrets.** `.gitignore` excludes `.env`, `*.key`, `*.pem`,
  `secrets/`. A pre-commit hook scans diffs with `detect-secrets`.
- **Reproducible.** Every artifact (PoC, writeup, demo) must include a
  `SETUP.md` and a runnable script.
- **Commit messages** follow Conventional Commits. Every commit includes
  `Co-Authored-By: Paperclip <noreply@paperclip.ing>`.
- **Disclosure discipline.** If research touches an unpatched third-party
  vulnerability, do not publish in-repo until the disclosure timeline
  documented in `DISCLOSURE.md` is satisfied.

## What's in here

- A working publishing pipeline (`make serve`, `make build`, GH Actions).
- One placeholder writeup at [`writeups/hello-world/`](writeups/hello-world/)
  to prove the pipeline end-to-end.
- A research-project template at [`research/_template/`](research/_template/).
- A tool template at [`tools/_template/`](tools/_template/).

## License

Code: MIT. Writeups: CC BY 4.0. See [LICENSE](LICENSE) and
[LICENSE-content](LICENSE-content).
