# <project name>

One-line summary of what this project investigates and why it matters now.

## Threat or capability

State the threat model or capability being studied. Cite primary sources.
Why now: what changed in the world, the codebase, or our understanding that
makes this worth a project.

## Setup

```sh
make bootstrap
```

Pin every version. Document the host OS, kernel, and any external services.

## Demonstration

What we ran. What it produced. Include captured output and a one-paragraph
interpretation. Link to `findings/` for raw artifacts.

## Generalization

Beyond this specific case. What is the class of issue. Who else is affected.
Which defenses apply broadly.

## Limit and honesty

- Things we did not test.
- Assumptions we are making.
- What would invalidate the finding.

## Defensive counterpart

For offensive research:

- Detection rules (Sigma, Snort, eBPF, or audit-log queries).
- Mitigation guidance for operators.
- Configuration changes that reduce blast radius.

## Disclosure

If this involves an unpatched third-party vulnerability, link the disclosure
timeline and current status here. **Do not publish PoC details before the
disclosure window closes.**
