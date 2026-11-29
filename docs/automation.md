# Automation roadmap

The first milestone deliberately establishes a faithful execution environment before attempting to automate project internals.

## Runtime boundary

Use the original RPG Maker VX Ace editor and the project's original RGSS3 runtime under the same persistent Wine prefix. Do not substitute mkxp-z or another reimplementation for compatibility tests: those are useful tools, but they do not prove behavior in the shipped VX Ace runtime.

## Planned script-debugging pipeline

1. Snapshot the project before changing it.
2. Decode the project's `Data/Scripts.rvdata2` data into a stable, reviewable script representation.
3. Apply script edits without changing script order, identifiers, or unrelated project data.
4. Rebuild the script table and validate that the project can be reopened.
5. Launch test play with a deterministic scenario.
6. Capture process output, screenshots, crash state, and any RGSS3 exception/backtrace.
7. Return a machine-readable result with the failing script and line when the runtime exposes enough information.

## Important compatibility constraints

- VX Ace uses RGSS3 (Ruby 1.9-era behavior), not modern system Ruby. Host-side tooling must not assume modern Ruby syntax is valid in game scripts.
- Script table serialization and compression must be verified against real VX Ace project files before writing a repacker.
- A game process that exits successfully is not necessarily a passing test; scenarios need explicit assertions or observable completion signals.
- GUI automation should be a fallback for editor-only workflows, not the primary way to edit source scripts.
- Test runs should operate on a disposable project copy so crashes or scripts that save data cannot corrupt the developer's source project.

## Next milestones

- Validate the image build and noVNC desktop startup on Linux/amd64.
- Exercise the licensed editor and RTP installation, project open/save, and editor test-play.
- Add a project inspection tool and a round-trip test for `Scripts.rvdata2`.
- Add a test runner protocol and structured diagnostic artifacts.
