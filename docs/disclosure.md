# Disclosure policy

We follow a **coordinated disclosure** model with a 90-day default timeline.

## Default timeline

| Day | Event |
|-----|-------|
| 0   | We notify the affected vendor with a technical writeup and a PoC. |
| 7   | Vendor acknowledges receipt. If no response, we follow up. |
| 30  | Joint check-in. We share any updated findings. |
| 90  | Public disclosure. If a patch is available, we coordinate timing. |
| 90+ | If unpatched and vendor unresponsive, we publish with mitigations. |

We will extend the timeline when the vendor is engaged and progress is real.
We will not extend it indefinitely.

## Out of scope

- Bugs in software that is already end-of-life with no replacement path.
- Self-DoS, social-engineering-only chains, and theoretical attacks without
  a working PoC.

## Reporting a vulnerability to us

If you find an issue in any tool or service we publish:

1. Open a private security advisory on the affected repo, **or**
2. Email `security@mata-faca.example` (replace with the real address once
   provisioned) with a PoC and reproduction steps.

We will respond within five business days.

## What we won't do

- Sell exploits.
- Brokers, intel feeds, and similar arrangements are not in scope for this
  shop.
- Publish PoCs that materially aid mass exploitation without mitigations
  and detection guidance shipped alongside.
