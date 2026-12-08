# AGENTS.md — musterstadt

Stadtwerke Musterstadt, runnable: the Open Utility Stack's journeys end to end on Docker
Compose. `README.md` describes the repository and `site/content/docs/` the guides; this
file holds the standing rules for an agent.

## Ground rules

- **Breaking changes are fine:** hard cuts, a note in `CHANGELOG.md`.
- **Some working directories are gitignored** (design notes, specifications, feedback
  files). Nothing published may point into them.
- **Docs and comments state current truth only.** History goes in `CHANGELOG.md`.
- **The public pages show runs, not plans:** no planned journeys, crates or platforms.

## Invariants

- **The runner is a test driver, not an engine.** The platforms talk to each other as in
  production; the runner starts the cast, triggers, moves the clock, injects faults,
  listens and checks. It never routes a message.
- **Generated, never drawn.** Every page, badge and clip comes from a recording.
- **Demo data only.** No real customer, meter or market-partner data, ever.
- `unsafe_code` forbidden, MSRV 1.85, `publish = false`.

## Build and test

```bash
just ci     # test, lint, deny: the gate
just site   # the documentation site
```
