# Archeoscope

> Unearth the domains buried in your code.

Archeoscope is a method kit for strategic Domain-Driven Design (DDD) on existing systems. Use it when you must understand an existing codebase: its subdomains, its bounded contexts, the Ubiquitous Language inside each boundary, and the context map between them.

The kit starts from a fresh context. It needs no agent memory and no earlier notes. The documents in this repository are the knowledge base.

## Contents

The kit is a set of method documents and thin project skills. The first three entries are phases; change review is a cross-cutting route, not a fourth phase.

1. **Concepts** — `strategic-ddd-outline.md`: what strategic DDD is (epistemic and operational views) and the pattern glossary, including §3.3 context mapping.
2. **Current state** — `reverse-engineering-guideline.md`: how to map an existing codebase. Start from the code. Produce current-state subdomains, bounded contexts, and a context map. Test each boundary on the language and rules that hold inside it. Use EventStorming only to fill gaps; the operator supplies the business knowledge.
3. **Transition** — `transition-planning.md`: how to turn current-state findings into a preserve, protect, change plan and an extraction sequence.

**Change review** — `review-guideline.md`: how to test one change against the big picture. The review fails fast when no map exists, or when the combined maps lack a required section without an explicit absence mark. It then checks the claimed scope against the affected contexts, probes for unowned or duplicated logic, unenforced invariants, lifecycle gaps, and stale map claims. It uses the same shape marks as discovery. It consumes an existing map as a document input; it does not rely on agent memory.

Current state and change review also carry **shape marks**: `reverse-engineering-guideline.md` §5.1 defines the method, and `shape-examples/php/` gives each boundary and model shape its own PHP file — the question, the evidence to look for, and an anti/positive pair in comments and code.

The ledger, `ddd-index.md`, is the sole entry point. It lists the goals and exactly which documents to load for each.

## Diagram checker

The documents need no runtime. Only `tools/mmd-verify.sh` does. It checks that each Mermaid diagram in a Markdown file compiles:

```
tools/mmd-verify.sh reverse-engineering-guideline.md
```

Prerequisites:

- `mmdc` — the Mermaid CLI, installed globally: `npm i -g @mermaid-js/mermaid-cli`
- Python 3
- A Chromium-capable environment

The script deletes its `work/` directory on each run and writes no files to `/tmp`.

## Using the skills

The skills are plain Markdown in the [Agent Skills](https://agentskills.io) format. They live in `.agents/skills/`, the shared cross-client location. Pi and other clients that scan that location find them on start. Grant project trust when your client asks; project-local skills load after that. Claude Code reads the wrappers in `.claude/skills/`. A client that does neither can read the `SKILL.md` file directly; no client-specific tool is needed. To support a client with another native directory, add a one-file wrapper that points to the canonical file, as the Claude Code wrappers do.

Ask your agent to reverse-engineer a repository from its URL. When your client exposes skill commands, you can also run the skill directly:

| Client | Command |
|---|---|
| Pi | `/skill:ddd-reverse-engineer https://github.com/OWNER/REPO` |
| Claude Code | `/ddd-reverse-engineer https://github.com/OWNER/REPO` |

The skill clones the repository (HTTPS only; it rejects embedded credentials) and follows the current-state route in `ddd-index.md`. It names the run directory from the start time, the model, and the effort label. It reads those labels from the client environment when the client sets them, and uses `unknown` otherwise. Where GitHub access is available, it uses the `gh` CLI to find linked docs, issues, PRs, and wiki pages; if a source is not accessible, it records that and continues.

To review a change against an existing map, pass a change reference and one or more map paths:

| Client | Command |
|---|---|
| Pi | `/skill:ddd-change-review <change-reference> <map-path>...` |
| Claude Code | `/ddd-change-review <change-reference> <map-path>...` |

The review skill accepts a pull request, base and head refs, or a diff with resolvable base and head. It accepts one or more big-picture maps: a general map, a change-scoped map, or both. It resolves explicit paths first, then the current run directory, and stops when no map resolves. An absent required section also stops the review before analysis, unless the map records an explicit absence. It uses the shape surface that the ledger names for the project's stack.

## Repository layout

```
README.md                                  this file
LICENSE                                    MIT license
.gitignore                                 excludes run artifacts and tool scratch
ddd-index.md                               ledger, sole entry point
strategic-ddd-outline.md                   concepts
reverse-engineering-guideline.md           current-state discovery method
transition-planning.md                     transition and improvement
review-guideline.md                        change review against the big picture
shape-examples/php/                         one shape per PHP file: question, evidence cue, anti/positive pair
AGENTS.md                                  working conventions for agent sessions
CLAUDE.md                                  loads AGENTS.md in Claude Code
.agents/skills/ddd-reverse-engineer/SKILL.md   canonical reverse-engineering skill
.agents/skills/ddd-change-review/SKILL.md      canonical change-review skill
.claude/skills/ddd-reverse-engineer/SKILL.md   Claude Code wrapper
.claude/skills/ddd-change-review/SKILL.md      Claude Code wrapper
tools/mmd-verify.sh                        mermaid verification script
tools/mmd-verify/puppeteer-config.json     mmdc config
```

Note: `.ddd-runs/` (per-run checkouts and analyses of external repositories) is intentionally ignored and never part of this package.

## License

MIT, see `LICENSE`.
