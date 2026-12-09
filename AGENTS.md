# Working conventions

Start with `ddd-index.md`. It is the only router for the method documents.

The skills live in `.agents/skills/`, the shared cross-client Agent Skills location. Claude Code reads them through the wrappers in `.claude/skills/`. When your client lists skills, use them. If the skill you need is absent from that list, read the relevant `SKILL.md` and follow it. Resolve paths from that skill directory.

Run artifacts go to `.ddd-runs/`. Git ignores that directory.

## Style
Communicate clearly applying progressive disclosure, problem solution impact style framing (without using those nouns directly), avoid all repetitions and apply strict ASD-STE100

## Commands and long running tasks
Make sure that commands you run are progressing as expected, kill them fast when they don't

## Fail fast approach
When debugging a problem, writing new codes or running a command make sure to run the most risky, newly added or under-construction operations, tools, tests and codes head-first so that we don't waste time waiting on things that we know already work