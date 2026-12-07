# `evolving` uses `movedPaths` Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use devorb:implementing to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** The monthly-cycle skill tells the owner where a missing tracked path went, and stops treating a renamed file as a new skill.

**Architecture:** Two lines in `skills/evolving/SKILL.md` (the `missingPaths` bullet of step 1, one row in the step 3 table), a new reference `skills/evolving/references/moved-paths.md` behind that row, and two decision items in `references/pr-template.md`. The detail lives in the reference because the skill sits at its ceiling.

**Tech Stack:** Markdown skill files, `node tools/check-skills.mjs`, `npm test`, fresh subagents on a scaffolded rehearsal repository.

**Spec:** `docs/specs/2026-12-07-evolving-usa-movedpaths-design.md`. The request came complete from another session, so it stands as the approval; this plan was run inline in the same session, without a second review.

## Global Constraints

- `skills/evolving/SKILL.md` ends at or under 2500 tokens (`wc -c`, bytes ÷ 4, rounded up). No rule under "Regras próprias" of `fusion/ledger/evolving.md` leaves.
- `missingPaths` and `R` on a `SKILL.md` stay owner decisions. The skill never edits `fusion/sources.json` on its own. The source never counts as no change, and its pin stays.
- A source path never reaches a command, and in the draft it sits in a fenced block.
- Skill text in English; ledger, spec and template in Portuguese.
- No paid run (`node tools/compare.mjs`, `claude plugin eval`). No version bump, no `CHANGELOG.md` entry, no merge, no push to `main`.

## Review Focus

- **A `movedTo` outside `paths`:** no `A` entry exists, so the new row never fires; the `missingPaths` item still names the destination and says it was not read. Covered by the second rename of the rehearsal fixture.
- **A `movedTo` with an odd name:** it is in `oddPaths`, and the `oddPaths` row sits above the new row, so it is refused and highlighted first. Not run.
- **`movedPathsError`:** the draft says the lookup failed and why, in the agent's words. Covered by the paper scenario.
- **A rename with no `D` entry** (file added and renamed inside the range): the reference's `--diff` step has no index to use. Not run; the tool cannot produce it for a path that was tracked at the pin.
- **The trimmed sentences:** only the paid comparison shows whether a trimmed phrase changed behavior in the existing five cases.

---

### Task 1: RED on a rename fixture

**Files:**
- Create (scratch, not committed): a fixture script that runs `evals/evolving-rehearsal/scaffold.sh` with `EVOLVING_SCENARIO=no-change`, then adds to the source a rename into a tracked folder followed by a rewrite, and a rename out of `paths`.

**Seam:** a fresh subagent told to run the rehearsal from a copy of the skill folder, returning `fusion/pr-draft.md`.

**Interfaces:**
- Consumes: nothing.
- Produces: the baseline failure, quoted, for the spec and the ledger.

- [x] **Step 1:** Build the fixture and confirm `node tools/source-diff.mjs --json` shows `A` on the `movedTo`, its folder in `newSkills`, and two `movedPaths` entries.
- [x] **Step 2:** Two rehearsal runs and one `movedPathsError` paper run with the skill from `main`. Expected: the renamed file listed as a candidate skill.

### Task 2: The skill, the reference and the template

**Files:**
- Modify: `skills/evolving/SKILL.md` (step 1 `missingPaths` bullet; step 3 table, one row above `newSkills`; four trimmed phrases)
- Create: `skills/evolving/references/moved-paths.md`
- Modify: `skills/evolving/references/pr-template.md` (two items after the `missingPaths` item)

**Seam:** the same subagent rehearsal; `node tools/check-skills.mjs` for the ceiling.

**Interfaces:**
- Consumes: the quoted failure from Task 1.
- Produces: the row text `` `A` or `R` on a `movedTo` `` and the reference path `references/moved-paths.md`, which the ledger cites.

- [x] **Step 1:** Add the two lines, measure with `wc -c`, trim until bytes ÷ 4 rounded up is at most 2500.
- [x] **Step 2:** Write the reference and the two template items.
- [x] **Step 3:** Rerun the three scenarios with the edited skill. Expected: no candidate skill for the renamed folder, old text against new text compared, one decision per rename, paths fenced.
- [x] **Step 4:** `node tools/check-skills.mjs` exits 0.
- [x] **Step 5:** After the branch review: the row also takes `R` (a rename git pairs arrives as `R`, with no `A` and no `D`), the folder rule is keyed on `movedTo` being a `SKILL.md`, the template block carries one entry per file with its commit. Baseline and rerun on a second fixture with a plain rename.

### Task 3: Ledger and verification

**Files:**
- Modify: `fusion/ledger/evolving.md` ("Origem por parte", "Fora", "Revisões")

**Seam:** `npm test`.

**Interfaces:**
- Consumes: the row and reference names from Task 2, the run results from Tasks 1 and 2.
- Produces: nothing for later tasks.

- [x] **Step 1:** Record the change, the trimmed phrases and the unpaid runs in the ledger, in Portuguese.
- [x] **Step 2:** `npm test` reports `fail 0`.
- [x] **Step 3:** Open the draft pull request with "Testes: pendentes" and the exact paid command.
