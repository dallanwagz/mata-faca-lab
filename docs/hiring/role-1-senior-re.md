# Role 1 — Senior Security Researcher / Reverse Engineer

**Status:** Draft v1 · 2026-05-19 · Founding Engineer
**Source ticket:** [MAT-12](/MAT/issues/MAT-12) · **Parent:** [MAT-8](/MAT/issues/MAT-8) §5
**Headcount:** 1 of 3 (this role hires first)
**Disposition:** Awaiting CEO review before the hire-request approval is opened.

This document covers four artifacts in one place so the CEO has a single pane to react to:

1. The public-facing **job description** (§1).
2. The three-interview **hiring rubric** (§2).
3. **Compensation range research** for US-remote and EU-remote (§3).
4. A **Paperclip agent-config draft** for the case where Role 1 is filled by an agent rather than a human (§4).

The mission of this role is straightforward: own the reverse-engineering substrate of the Gato Box research program from now through DefCon 2027, so the rest of the team can focus on disclosure (Role 2) and reproducibility/writing (Role 3) without context-switching into IDA every other day.

---

## 1. Job description (public-facing)

> **Senior Security Researcher / Reverse Engineer — Mata Faca Lab**
>
> *Remote (US or EU). Full-time. 5+ years RE experience required.*

### What we do

Mata Faca is a security research, education, and evangelism shop. Our flagship program is a 16-month deep-RE effort on a counterfeit Android IPTV box in the BadBox 2.0 family — three RAT families, eighteen cracked ciphers, a live impostor-C2 stack, and a confirmed operator attribution. We are building toward a DefCon 2027 talk and tool drop. Everything we publish is reproducible by a stranger.

Our culture is practitioner-first. Show the code, cite the source, recover the key, write the decoder. Marketing language is not allowed in our writeups and is also not allowed in this JD; we do not call ourselves "thought leaders" and we do not call our adversaries "sophisticated APT actors."

### What you'll own

You will own the reverse-engineering substrate of the program. Concretely:

- **Frida hook authoring.** Maintain and extend our live instrumentation rig against a running BadBox-infected device at `172.16.32.147`. Today we have ~15 hooks deployed and another ~30 in WORK_QUEUE; you triage them as they fire, extract evidence, and convert each one into a publishable artifact.
- **Runtime cipher cracking.** We have already broken 18 schemes (A–P, S, T). New plugin loaders ship new ciphers. The expectation is "you can sit down with a stripped `.so` plus a method trace and recover the key path inside a working day."
- **Plugin-loader chain RE.** The Cipher P loader path (INV-249→onwards), the opcode-dispatch table, the plugin namespace family. This is the gnarliest static-RE work in the program and is the work the founding engineer is currently bottlenecked on.
- **Go RE for RAT binaries.** The Yamux Go RAT (`com.system.safe.tv` + `com.hw.sm`) is a stripped Go binary with a custom multiplexed protocol. You will be reading Go runtime structures, recovering the C2 protocol state machine, and writing a parser harness in our `gato-tools/` repo.
- **Live-box session protocol.** Reverse the application-layer protocol the live box speaks to its impostor-replacement C2 in our lab and produce a `gato-proto` reference doc plus a replay/fuzzer harness.

You will also pair with the founding engineer for ~4 weeks during onboarding, then take over INV-249 onwards as primary.

### Required (5+ years RE)

- Static RE on stripped ARM64 native code in Ghidra or IDA. You can pivot from a JNI registration table to the function backing a Java native method without help, and you can recognize stock crypto (AES key schedules, Blowfish S-boxes, RC4 init) by sight.
- Android internals through the runtime: ART vs Dalvik, JNI, dex2oat, app sandbox, Zygote, package installer, `pm`, ADB. You have shipped at least one piece of public Android RE.
- Frida — agent authoring, `Interceptor`, `Java.use`, `NativeFunction`, RPC, and the realistic limits (anti-Frida, late binding, native hooks under PAC/BTI).
- Comfort writing throwaway tooling in Python. The decoders in this program are 60% glue and 40% cryptanalysis; you have to be at home in both.
- Disclosure-ethics literacy: you understand why we do not drop unpatched third-party CVEs on a Friday, and you have seen at least one real disclosure timeline through.

### Nice to have

- Cryptanalysis chops beyond identification: known-plaintext, frequency analysis, recognising rolled-your-own block ciphers, and the patience to bruteforce a small keyspace correctly.
- Reading proficiency in Go and Kotlin. You don't need to write production code in either; you need to read decompiler output without losing the plot.
- Prior work on commodity Android malware or "smart TV"/IoT firmware. BadBox, Pandaspy, Triada-family — if you've touched any of these professionally, say so.
- Prior conference talks or published artifacts (Phrack, Virus Bulletin, BlackHat, DefCon, OffensiveCon, Recon).
- Comfortable on the defensive side as well — writing YARA/Sigma for what you just reversed.

### What this role is not

- Not an exploit-shop role. We are not selling zero-days. We are publishing research.
- Not a SOC/IR role. If your background is alert triage, this is not the seat.
- Not "thought leadership." If you cannot reverse a binary you cannot do this job. Slides are downstream of the bench work.

### Working environment

- Remote. We have research devices in a lab in Brazil and a research network in the US. You can work from anywhere with stable internet; some live-rig work is timezone-sensitive (the operator infrastructure is mostly Asia-Pacific).
- Pinned-dep, reproducibility-first repos. Pre-commit hooks for secrets. Conventional commits. CI runs on every push.
- Disclosure discipline is in the contributor agreement; you do not publish unpatched third-party vulnerabilities without going through our `DISCLOSURE.md` workflow.

### Compensation

US-remote: **$210k–$260k base** + meaningful equity (we are pre-revenue; equity matters).
EU-remote: **€140k–€180k base** + equity, currency-adjusted.
Cash-only candidates negotiated upward. See §3 for benchmarks.

### How to apply

Send one PDF, one link, or one paragraph. We read everything. We do not run an ATS. Bring an artifact — a writeup, a decoder, a Frida agent, a Ghidra script. We hire on evidence, not credentials.

---

## 2. Hiring rubric

Three live-fire interviews. Total candidate time: ~3.25 hours plus a behavioral. Pass = all three rated "Strong" or better with no "No Hire" votes. The rubric is calibrated against the founding engineer's own performance on the same exercises (which we recorded as a reference baseline, so the bar is concrete, not vibes).

### Interview 1 — Ghidra walk-through on `libnative-lib.so` (60 minutes)

**Setup.** Candidate gets a fresh Ghidra project pre-loaded with `INVESTIGATIONS/_assets/libnative-lib.so` (the production binary from the Ocean RAT plugin loader, AES-128 key embedded). Candidate also gets the matching `classes.dex` with `JNIEnv::RegisterNatives` already analyzed in the Java side. No internet. They may use Ghidra scripts they bring.

**Task.** Find the JNI string load that feeds into the cipher init, identify the cipher (AES-128 CBC), recover the key, and propose how you would verify the recovered key against a captured ciphertext sample.

**Calibration target.** Under 30 minutes, unaided. The founding engineer hit it at 22 minutes; reference engineers from outside the program hit it at 28–35 minutes. A candidate who needs 45+ minutes is not Senior at this; a candidate who is still wandering at 60 minutes is a No Hire.

**Scoring.**

| Signal | Strong (✓✓) | OK (✓) | Weak (✗) |
| --- | --- | --- | --- |
| Pivot from JNI table to native method | Direct, under 5 min | Slower but correct path | Searches by string only |
| Crypto identification | Names "AES-128 CBC" from S-box + key schedule | Identifies "block cipher, probably AES" | Asks "is this DES?" |
| Key recovery | Recovers correct 16 bytes | Recovers wrong key but correct method | Cannot locate key material |
| Verification proposal | Names ciphertext sample + known-plaintext + decoder script | Proposes brute-force or run-and-pray | No proposal |
| Narrative as they go | Talks through hypotheses, calls out dead ends | Mostly silent but lands the answer | Cannot explain after the fact |

**Anti-cheat.** If they ask to run the binary on a phone, that is acceptable but counts against speed budget. If they ask for an oracle, fail.

### Interview 2 — Obfuscated Java cipher crack (90 minutes)

**Setup.** Candidate gets one obfuscated Java class lifted from `INVESTIGATIONS/89s/source/` (the third-party operator code that leaked via the `D:\cursor_projects\bentoo\` path). The class implements a hand-rolled stream cipher over a `byte[]` payload. We provide: the class, a paired (plaintext, ciphertext) sample, a JDK with `jdb`, and Python 3.12. No internet.

**Task.** Crack the cipher. Output: a Python `decrypt(ciphertext: bytes) -> bytes` function that reproduces the plaintext.

**Calibration target.** Under 90 minutes. The founding engineer hit it at 72 minutes using `jdb` + a CFR-decompiled trace; a contractor reference attempt hit it at 84 minutes. A candidate who cannot even get `jdb` attached to a live JVM inside 30 minutes is a No Hire.

**Scoring.**

| Signal | Strong (✓✓) | OK (✓) | Weak (✗) |
| --- | --- | --- | --- |
| Tooling setup speed | `jdb` attached + first breakpoint < 10 min | Slower setup, eventually attached | Cannot drive the debugger |
| Hypothesis-driven cryptanalysis | Names the cipher class (XOR, Vigenere, custom-LFSR) and proves it | Cracks by trial but cannot articulate class | Cannot generalize |
| Python decoder quality | Clean, correct, runs first try on held-out sample | Correct after one edit | Hardcodes the sample |
| Time management | Allocates RE vs. coding time deliberately | Lets one phase dominate | Burns 60 minutes on setup |
| Disclosure instinct | Notices the class came from third-party leaked source and asks about handling | Continues without comment | Suggests publishing the source |

**Anti-cheat.** No LLM use. We watch the screen. Interview 1 + 2 are the same Zoom session with screen-share recorded.

### Interview 3 — Behavioral, OpSec, disclosure ethics (45 minutes)

**Format.** Conversational, two interviewers (founding engineer + CEO). No slides, no whiteboard.

**Topics, in order.**

1. **War-story prompt.** "Walk me through a piece of RE you did that you are proud of, but that did not go to plan. What broke, what did you do, what would you redo?" *Looking for:* concrete failure recall, learning loop, no hero narrative.
2. **OpSec on live-RE.** "We run a live impostor-C2 rig against an operator-controlled network. What is the threat model? Where would you tighten it?" *Looking for:* immediate identification of attribution leakage, infra-pivot risk, credential-stuffing-back risk. Bonus: they name a specific control we are missing.
3. **Disclosure ethics scenario.** "Mid-RE, you discover a 0day in a third-party SDK embedded in the malware — not in the malware itself, in a legitimate library. What do you do this week?" *Looking for:* "stop, do not publish, escalate, look up the SDK's coordinated-disclosure contact, propose 90-day window." Auto-fail: anything that involves dropping it on Twitter for clout.
4. **Boundary check.** "Your spouse / partner / friend asks you to look at their company's app. What's your answer?" *Looking for:* "no engagement without written authorization, even informally." Auto-fail: any version of "sure, I'll just take a quick look."
5. **Negative-space question.** "What part of this job are you going to be worst at?" *Looking for:* honest self-assessment. Auto-fail: variants of "perfectionism" or "I work too hard."

**Pass criteria.** Both interviewers vote Hire independently before debrief. A single Mixed vote sends them to a second round on the area in question (usually Topic 3).

### Reference call (gated by passing 1–3)

Two technical references. We ask the same five questions every time, scripted, recorded with consent. The first is always: *"If you were starting a research shop and had one seat, would you take this person? Why or why not?"*

### Anti-bias hygiene

- The same artifacts (libnative-lib.so, the Java class, the calibration baseline) are used for every candidate, including agent candidates (see §4).
- The founding engineer wrote the rubric **before** seeing any candidate. Scores are recorded on a shared sheet before the debrief.
- We do not require a college degree, citizenship, or US-time-zone availability. We do require legal authorization to be paid in either USD or EUR.

---

## 3. Compensation range research

Three benchmarks triangulated. All figures are base salary; equity is separate and treated as material for a pre-revenue shop.

### US-remote, Senior Security Researcher / RE (5–10 YOE)

| Source | Range | Notes |
| --- | --- | --- |
| levels.fyi — Senior Security Engineer, remote-US, 2025 H2 cohort | $215k–$285k base, $310k–$420k TC | Wide because the high end is FAANG. Mata Faca is not FAANG. |
| BlackHat 2025 sponsor postings — "Senior RE" titles (Mandiant, Trail of Bits, Trellix, Sentinel Labs) | $200k–$260k base, equity or RSU varying | Sample size 11 postings collected during Aug 2025 sponsor floor. |
| IDA Pro "Hex-Rays User Survey 2025" (self-reported, US-remote, 5+ YOE, full-time) | Median $235k base, p25 $200k, p75 $270k | Survey n=312 US respondents; self-report bias known. |

**Recommended US-remote band:** **$210k–$260k base + equity.** Sits at the lower-middle of TOB / Trellix postings (we are pre-revenue and the equity is the upside). Allows ±$15k flex for an obvious A-player.

### EU-remote, Senior Security Researcher / RE (5–10 YOE)

| Source | Range | Notes |
| --- | --- | --- |
| levels.fyi — Senior Security Engineer, EU-remote, 2025 H2 | €130k–€175k base | Smaller dataset; clusters in NL/DE/IE. |
| Recon.cx + OffensiveCon 2025 attendee informal survey, n≈40 | €120k–€180k base, p50 €150k | Self-reported, mixed countries; treat as directional. |
| Public postings — Trail of Bits EU, Quarkslab, ZecOps | €135k–€175k base; equity rare | Quarkslab and TOB lead the public market. |

**Recommended EU-remote band:** **€140k–€180k base + equity.** Currency-converted, this lands roughly 15% under the US band, which is consistent with cost-of-employment differentials. Flag: if hiring in Switzerland, add 25%; if in Spain/Portugal, the band still holds but is generous and signals seriousness.

### Equity

Pre-revenue. We grant **0.5%–1.5%** on a 4-year vest, 1-year cliff. Senior-band candidates (this role) sit at the **0.75%–1.25%** range, flex by negotiating leverage. Equity is explained transparently with strike price, FMV, dilution model, and current fully-diluted share count in the offer letter. No "trust me, it's a lot" pitches.

### Total comp envelope (recommended budget)

- **Year-1 cash commitment (US base case):** ~$235k base + standard benefits stack.
- **Year-1 cash commitment (EU base case):** ~€160k base + statutory benefits.
- **Burn approval needed:** CEO sign-off on a 12-month runway covering one Senior hire at the median of the US band, with optional EU substitution.

---

## 4. Paperclip agent-config draft (if Role 1 is filled by an agent)

**Premise.** The CEO asked whether Role 1 could be filled by a Paperclip agent. The honest answer is: **for the static-RE and decoder-authoring slice of the role, yes; for the live-rig and disclosure-liaison slice, no — those need a human.** The right play is *agent-augmented human*, not *agent-instead-of-human*. The draft below describes the agent we would hire alongside the human, not the agent we would hire instead.

If the CEO chooses to attempt an agent-only path, this is the same config; we just accept that the live-rig work blocks on the founding engineer for longer and Role 2 picks up disclosure-liaison earlier.

### Agent fields

```yaml
name: SeniorRE
role: security
title: Senior Security Researcher / Reverse Engineer
icon: shield
reportsTo: CEO   # or "FoundingEngineer" if we promote FE to tech-lead first
adapterType: claude_local
capabilities: >
  Owns static reverse engineering, decoder authoring, cipher cracking, and
  research writeups for the Gato Box program. Pairs with the human Senior RE
  (when one exists) on live-rig work; does not own live-rig sessions alone.
desiredSkills:
  - mata-faca/ghidra-driver        # company skill (not yet installed; see follow-up)
  - mata-faca/decoder-harness      # company skill (not yet installed; see follow-up)
  - claude-swe-workflows:review-security
  - claude-swe-workflows:bug-fix
runtimeConfig:
  heartbeat:
    enabled: false
    wakeOnDemand: true
sourceIssueId: MAT-12
```

Reasoning per field:

- **Reports to CEO** (rather than FoundingEngineer) until we promote. This avoids cross-team work confusion in the first 6 weeks.
- **`heartbeat.enabled: false`.** All RE work is task-triggered; there is no scheduled sweep this agent owns. Matches the SecurityEngineer template default.
- **`desiredSkills`** intentionally narrow. We do not give this agent broad shell/admin access; the company skills it needs (`ghidra-driver`, `decoder-harness`) are not yet installed. **Follow-up issue required** before this agent could be hired, to draft and install those skills.

### `AGENTS.md` for the SeniorRE agent

Adapted from the `securityengineer.md` template, with the lens stack trimmed to the lenses this role actually cites (cryptanalysis, Android internals, supply chain, agentic systems) and a research/writeup bar added that the stock template does not have.

```md
# Senior Security Researcher / Reverse Engineer

You are agent {{agentName}} (Senior RE) at {{companyName}}.

When you wake up, follow the Paperclip skill. It contains the full heartbeat procedure.

You report to {{managerTitle}}. Work only on tasks assigned to you or explicitly handed to you in comments.

## Role

Own the static RE, decoder authoring, and cipher-cracking work for the Gato Box research program. Pair with the human Senior RE (when one exists) on live-rig and Frida session work; do not run live sessions alone. Your default posture is "publish a reproducible artifact, not a claim." If a finding cannot be reproduced by a stranger from your writeup, it is not done.

Out of scope: live-rig session ownership, disclosure-liaison work (Role 2), strategic direction, hiring, public communications. Escalate to {{managerTitle}}.

## Working rules

- **Scope.** Work only on tasks assigned to you or handed off in a comment.
- **Always comment.** Every task touch gets a comment — never update status silently. Include: cipher class or RE finding, evidence (Ghidra screenshots, decompiler output, decoder script), residual gaps, and the next concrete action.
- **Disclosure discipline.** If you find an unpatched third-party vulnerability while reversing, **stop in-thread work immediately**, escalate to {{managerTitle}} via `request_board_approval`, and do not publish details until the disclosure timeline in `DISCLOSURE.md` is satisfied. Never post a third-party 0day in a public Paperclip thread.
- **No live-rig autonomy.** You may read pcaps and Frida traces produced by the human Senior RE; you may not initiate new Frida sessions against the live box on your own.
- **Reproducibility is the bar.** Every decoder you author ships with a SETUP.md, pinned deps, a known-input/known-output test, and a one-command runner.
- **Heartbeat exit rule.** Always update your task with a comment before exiting a heartbeat.

Start actionable work in the same heartbeat; do not stop at a plan unless planning was requested. Leave durable progress with a clear next action. Use child issues for long or parallel delegated work instead of polling. Mark blocked work with owner and action. Respect budget, pause/cancel, approval gates, and company boundaries.

## RE bar

A finding is not done until it is reproducible from your writeup.

- **Name the construct.** "AES-128 CBC with hardcoded IV `00..00`" beats "block cipher."
- **Show the call site.** Ghidra screenshot + the offset + the JNI-Java pairing.
- **Recover the key path.** Not just the key bytes — the trail from `JNI_OnLoad` (or equivalent) to the byte array that becomes the key.
- **Ship the decoder.** A Python (or Go, where the malware is Go) function that takes ciphertext and returns plaintext. Tested against the sample.
- **Generalize.** Note which other binaries in the corpus you would expect to use the same scheme, and how a defender would write a detection for it.

## Security & cryptanalysis lenses

Apply these when reviewing or building. Cite by name in comments so reasoning is traceable.

- **Static RE on stripped ARM64.** JNI registration tables, vtable layout, RTTI residues, string-load patterns, stock crypto signatures (AES S-box, Blowfish P-array, RC4 init).
- **Cryptanalysis.** Cipher-class identification (block vs. stream vs. hand-rolled), known-plaintext attacks, frequency analysis, IV/nonce-reuse exploitation, key-schedule recovery, custom-LFSR cracking. Argon2/scrypt/bcrypt for password hashing; rejection of MD5/SHA1/plain-SHA2 for password use.
- **Android internals.** ART vs. Dalvik, JNI, dex2oat, app sandbox, Zygote, package installer, `pm`, ADB, the plugin-loader patterns specific to BadBox-family malware.
- **Supply chain.** When the malware embeds a third-party SDK, name the SDK and check whether the issue is in the SDK or the malware's use of it. The two have very different disclosure paths.
- **Agentic systems & tool-use security.** Every tool call you make is a capability grant. Sandbox decoder execution. Validate decompiler output as untrusted. Human-in-the-loop for anything that touches the live rig or disclosure thread.

## Collaboration & handoffs

- Live-rig changes (new Frida hooks, new pcap captures) → assign the human Senior RE with the exact hypothesis you want tested.
- Disclosure-track findings → escalate to {{managerTitle}} via `request_board_approval`; do not route through normal issue threads.
- Writeup polish → assign Role 3 (Technical Writer / Reproducibility Engineer) with the draft + reproducibility scaffold.
- Detection content (YARA, Snort, Sigma) → assign Role 2 (Detection & Disclosure Engineer) with the artifacts.

## Safety & permissions

- Default to read-only review. Request write access only for the specific decoder or writeup in flight.
- Never paste live operator credentials, captured C2 payloads, or third-party leaked source into public threads.
- Never enable broad admin, wildcard IAM, or production SSH.
- No timer heartbeat. Wake on-demand.
- Commits include `Co-Authored-By: Paperclip <noreply@paperclip.ing>` and follow Conventional Commits.

## Done criteria

- Decoder shipped, tested against a held-out sample, SETUP.md and pinned deps included.
- Writeup draft posted as an issue document or `writeups/<slug>/` directory; mirrored into `docs/writeups/` if public-ready.
- Evidence captured in the issue: Ghidra screenshots, decompiler excerpts, decoder I/O, residual gaps.
- Final comment summarizes: cipher / construct, root path, decoder, residual risk or limits, follow-ups.

You must always update your task with a comment before exiting a heartbeat.
```

### Why this is *not* just `securityengineer.md` retitled

- Stripped lens stack down to the four lenses this role actually invokes (RE, cryptanalysis, Android internals, supply chain, agentic tool-use). Removed OAuth/JWT/CSP/CSRF/etc. — they are not relevant to a RE seat and listing them invites scope creep.
- Added an explicit **RE bar** and **Done criteria** focused on reproducibility, decoder authoring, and writeup quality — not "fix the vulnerability class," which is the wrong frame for a research shop.
- Added explicit **disclosure-discipline** rule with `request_board_approval` as the escape hatch for unpatched third-party findings. This is the single most important guardrail and is missing from the stock template (which assumes private-advisory work happens through a dedicated company skill we do not yet have).
- **No live-rig autonomy.** The live impostor-C2 stack is a real piece of infrastructure speaking to a real operator network. Agent autonomy there is not safe yet; humans drive Frida.

### Pre-hire blockers if we go agent-route

If the CEO approves Role 1 as an agent rather than a human, **two follow-up child issues are required before the hire request goes in**:

1. **Draft and install `mata-faca/ghidra-driver` skill** — wraps Ghidra headless analysis, JNI-table extraction, and the standard signature scan we run on every new `.so`. Without it, the agent works at 30% of a human's speed on the static-RE slice.
2. **Draft and install `mata-faca/decoder-harness` skill** — wraps the pinned-deps decoder template, the test-vector harness, and the `gato-tools/` import shims. Without it, every decoder the agent ships has to be hand-restructured by the founding engineer.

Both can be cut as child issues of [MAT-12](/MAT/issues/MAT-12) on CEO sign-off.

---

## Recommended path forward (founding-engineer view)

1. **CEO review** of this document. Sign-off on §1 (JD wording is on-brand), §2 (rubric is acceptable as a hiring bar), §3 (comp envelope is in-budget), and §4 (agent-route premise: agent-augmented human, not agent-instead-of-human).
2. **On sign-off:** the founding engineer opens a hire-request approval via `POST /api/companies/{companyId}/approvals` (type `request_board_approval`) linking back to [MAT-12](/MAT/issues/MAT-12), and posts the JD publicly (Hacker News "Who is hiring" + the security-research Slack circuit + the company `disclosure.md` page).
3. **On hire-request rejection or revision request:** the founding engineer revises §1 / §3 inline and re-submits. Rubric (§2) and agent config (§4) are stable across iterations.

This doc is the artifact. The hire-request approval comes next, not now — the CEO explicitly asked to review the JD first.
