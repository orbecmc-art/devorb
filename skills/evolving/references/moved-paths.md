# A tracked file the source renamed

Read this when step 3 meets an `A` or `R` entry whose path is the `movedTo` of an entry in that source's `movedPaths`. Each entry is `{ path, movedTo, commit }`: source commit `commit` renamed the tracked file `path` to `movedTo`.

`movedTo` is a source path. It reaches a command only as an index, like every other source file.

## One rename, one owner decision

The `missingPaths` item, the `D` entry of `path` when `files` has one, and the `A` or `R` entry of `movedTo` are one event: a rename. The draft carries it once, as the `missingPaths` item with `movedPaths` in `pr-template.md`. Neither entry gets an owner decision of its own, an `R` or a `D` on a `SKILL.md` included.

When `movedTo` is a `SKILL.md`, its folder is the old skill under a new name: it stays out of "Candidata a skill nova" even when `newSkills` lists it. Any other file of that folder that is not a `movedTo` follows the table as usual.

## The content change

The file still feeds the skill that `path` feeds in the map. Read it by index:

- **New text:** `--show` on the index of the `A` or `R` entry. `--diff` on that index prints the whole file as added, because the old path is outside its comparison.
- **Old text:** `--diff` on the index of the `D` entry of `path`, every line marked as removed. An `R` has no `D` entry, so its old text is out of reach.

With both texts, what changed is the old against the new, and an idea present in both did not change. With the new text alone, set it against the skill and its ledger. Either way, classify the result as an `M` on a file of that skill, with the rows of the step 3 table from "Feeds no skill in the map" down.

Skip the reading when either entry is in `oddPaths` or `scriptsOrHooks`: the first row of the table already decided it.

The source keeps its pin while the rename waits for the owner, and what you adopt or refuse goes to the ledger as usual.
