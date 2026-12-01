# DDD Expert Workspace

A self-contained bootstrap workspace for strategic Domain-Driven Design (DDD)
working sessions. It is designed to start from a fresh context: no pre-existing
notebooks, no external memory. The documents in this repository *are* the
knowledge base.

## What this is

A curated set of Markdown guides plus a thin agent skill that together drive a
repeatable, evidence-first DDD workflow:

1. **Concepts** — `strategic-ddd-outline.md`: what strategic DDD is (epistemic
   and operational views), pattern glossary (including §3.3 context mapping).
2. **Current-state discovery** — `reverse-engineering-guideline.md`: how to
   build as-is maps (subdomains, bounded contexts, context map) of an existing
   codebase, code-primary with EventStorming as an optional operator-centered
   gap-filler.
3. **Transition / improvement** — `transition-planning.md`: how to turn as-is
   findings into a preserve / protect / change plan and an extraction sequence.

The ledger, `ddd-index.md`, is the sole entry point: it lists the goals and
exactly which documents to load for each.

## Support tooling

- `tools/mmd-verify.sh` verifies that every Mermaid diagram in a Markdown file
  compiles. It is workspace-local (no `/tmp` dependency) and wipes its own
  `work/` directory on each run.

### Prerequisites (for the diagram checker only)

- `mmdc` — the Mermaid CLI, installed globally: `npm i -g @mermaid-js/mermaid-cli`
- Python 3
- A Chromium-capable environment

The documents themselves need no runtime.

## Using the skill

The packaged skill, `.pi/skills/ddd-reverse-engineer/SKILL.md`, starts a
strategic current-state analysis from a remote Git repository URL. It follows
the current-state route in the ledger and uses this workspace's documents as
its method. It requires a Pi harness (which loads skills from `.pi/skills/`
and exposes the `PI_MODEL` / `PI_REASONING_LEVEL` environment variables) — the
skill content itself is plain Markdown and portable.

## Repository layout

```
ddd-index.md                    ledger — sole entry point
strategic-ddd-outline.md        concepts
reverse-engineering-guideline.md  current-state discovery method
transition-planning.md          transition / improvement
AGENTS.md                       working conventions for agent sessions
.pi/skills/ddd-reverse-engineer/SKILL.md  thin project skill
tools/mmd-verify.sh             mermaid verification script
tools/mmd-verify/puppeteer-config.json    mmdc config
```

Note: `.pi/ddd-runs/` (per-run checkouts and analyses of external repositories)
is intentionally ignored and never part of this package.

## License

MIT — see `LICENSE`.
