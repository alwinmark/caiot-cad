# ToDo — SolidCraft migration and Agentic Development Lifecycle

## Requirements
- R1: Replace OpenSCAD as the active CAD toolchain with SolidCraft, using editable parametric models and reproducible headless generation and verification.
- R2: Implement and exercise the Agentic Development Lifecycle with Sol, Luna and Terra, including persistent task handoff, BDD, meaningful Red/Green/Refactor, independent review, task commits and integrated retrospective.

## Current phase: Sol — requirements analysis
- [ ] Apply three-amigos to R1 and R2; document rules, examples, edge cases and open questions in BDD/arc42/ADRs. Clarify consequential decisions with the owner.
- [ ] Decompose accepted requirements into task IDs, dependencies, ownership and executable acceptance criteria.

## Candidate milestones (not yet accepted task decomposition)
- [ ] Verify Codex agent/skill discovery and actual subagent execution; exercise lifecycle on a small task.
- [ ] Verify SolidCraft version, installation, headless CLI/MCP and reproducible geometry checks in target workspace.
- [ ] Inventory legacy OpenSCAD model and constraints; establish migration parity criteria before modifying geometry.
- [ ] Reconstruct editable parametric SolidCraft models; compare geometry against reference and record discrepancies.
- [ ] Switch active toolchain and documentation after parity acceptance; decide archival/removal of legacy sources with owner.
- [ ] Run Terra reviews, Luna remediation and Sol acceptance per task; commit evidence.
- [ ] Verify integrated result and write review/summary.md including hotspots, human checks and agent/skill improvements.

## Existing evidence
GitHub writes verified; agent definitions and skills exist as unvalidated bootstrap drafts. No SolidCraft runtime, migration, native subagent execution or independent review verified yet.

## Next action
Sol starts requirements analysis for both requirements. Preserve legacy CAD and existing agent configuration until validated. Do not treat candidate milestones as approved acceptance criteria.
