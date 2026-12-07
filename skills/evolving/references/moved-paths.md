# A tracked file the source renamed

Read this when step 3 meets an `A` entry whose path is the `movedTo` of an entry in that source's `movedPaths`. Each entry is `{ path, movedTo, commit }`: source commit `commit` renamed the tracked file `path` to `movedTo`.

`movedTo` is a source path. It reaches a command only as an index, like every other source file.

## One rename, one owner decision

The `missingPaths` item, the `D` entry of `path` and the `A` entry of `movedTo` are one event: a rename. The draft carries it once, as the `missingPaths` decision with `movedPaths` in `pr-template.md`. The folder of `movedTo` is the old skill under a new name: it stays out of "Candidata a skill nova" even when `newSkills` lists it, and the `D` entry gets no decision of its own.

## The content change

The file still feeds the skill that `path` feeds in the map. What changed in it is `path` at `from` against `movedTo` at `to`:

- `--diff` on the index of the `D` entry of `path` prints the old text, every line marked as removed;
- `--show` on the index of the `A` entry prints the new text.

Classify that difference as an `M` on a file of that skill, with the rows of the step 3 table from "Feeds no skill in the map" down. An idea present in both texts did not change. The source keeps its pin while the rename waits for the owner, and what you adopt or refuse goes to the ledger as usual.
