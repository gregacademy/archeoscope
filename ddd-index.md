# DDD Knowledge Ledger — Entry Point

> **Assumption:** this workspace is the bootstrap area for DDD-expert sessions starting from a fresh context — no pre-existing notebooks, no external memory. The documents in this folder *are* the knowledge base. Read only what your goal needs.

---

## How to bootstrap

1. Read this ledger (you are doing it now).
2. Pick your goal in the table below.
3. Load the listed documents — and nothing else.
4. Use those documents for the method and the project’s sources for evidence.

To start from a remote repository in Pi, run `/skill:ddd-reverse-engineer https://github.com/OWNER/REPO` from this workspace. The [project skill](.pi/skills/ddd-reverse-engineer/SKILL.md) follows the current-state route below.

To review a change against an existing big-picture map, run `/skill:ddd-change-review` with a change reference and one or more map paths. The [project skill](.pi/skills/ddd-change-review/SKILL.md) follows the review route below.

## Document inventory

| Doc | Content | When to load |
|---|---|---|
| `strategic-ddd-outline.md` | Concepts: what strategic DDD is, epistemic + operational view, pattern glossary | Understanding terminology / theory |
| `reverse-engineering-guideline.md` | How-to: build as-is maps (subdomains, bounded contexts, context map) of an existing codebase | Goal: understand the current state |
| `transition-planning.md` | How-to: turn as-is findings into a preserve / protect / change plan and extraction sequence | Goal: improvement after discovery |
| `review-guideline.md` | How-to: test a change against the big picture; fail-fast input gate, scope match, defect probes, reconciliation, review delivery | Goal: review a change against an existing big-picture map |
| `shape-examples/php/` | One PHP file per shape: question, evidence cue, anti/positive pair | Marking weak boundaries while tracing PHP code |
| `ddd-index.md` | This ledger | Always first |

## Phase flow

The goals build on each other:

1. **Concepts** — `strategic-ddd-outline.md` (foundation)
2. **Current-state discovery** — `reverse-engineering-guideline.md`; consumes outline definitions
3. **Transition / improvement** — `transition-planning.md`; consumes discovery artifacts (context map, subdomain map, matrix, classification, shape marks)

**Shape marks** run inside current-state discovery and change review: the guidelines name the anti-shapes met while tracing, and the pairs live in the surface for the project's stack. Marks do not add a phase and do not replace the rule trace.

**Change review** is cross-cutting. It consumes discovery artifacts, tests one change against them, and records corrections to the map. It is not a phase, and it does not redraw the as-is map except through recorded corrections.

## Goals → what to load

| If your goal is… | Builds on | Load |
|---|---|---|
| Understand strategic DDD concepts | — | `strategic-ddd-outline.md` |
| Reverse-engineer the current state of an existing codebase | Outline definitions | `reverse-engineering-guideline.md` (+ outline §2.3–§2.5 boundary model, §3.1–§3.3 operational model; the shape surface for code marks, below) |
| Plan a transition / improvement after discovery | Discovery artifacts (context map, UL glossary, subdomain map, matrix, classification, shape marks) | `transition-planning.md` (+ outline §2.5 boundary properties, §3.3 for patterns) |
| Review a change against the big picture | Discovery artifacts (subdomain map, context map, UL glossary, matrix, invariants, findings) | `review-guideline.md` (+ shape-mark method in `reverse-engineering-guideline.md` §5.1; outline §2.5 boundary properties, §3.3 for patterns; the shape surface for code marks, below) |

## Code-shape surface

The methods name code shapes while they trace. The pairs are per stack:

| Stack signal | Surface |
|---|---|
| `composer.json`, or PHP source as the primary stack | `shape-examples/php/` |
| another stack | use the shape names and questions; no pairs for that stack |

The ledger is the only router. Add a stack with one directory and one row here. Do not add a pointer from one surface to another.

## Notes

- **Self-contained:** no notebook pages or prior memory are assumed. If you later want agent-memory reuse, create it from these documents — not the other way around.
- **As-is vs target:** the reverse-engineering guideline stops at discovery; improvement is a separate activity (`transition-planning.md`). Do not mix them.
- **Shape marks are evidence.** Record each mark with a source and a confidence. The method is in `reverse-engineering-guideline.md` §5.1; a clean region is not proven by the absence of marks.
- **Mermaid diagrams** inside the `.md` files are the source of truth. When editing them, verify compilation with `tools/mmd-verify.sh <file.md>` (workspace-local, no `/tmp` dependency; requires the globally installed `mmdc` binary, Python 3, and a Chromium-capable environment; each run wipes `tools/mmd-verify/work/`).
