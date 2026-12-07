# `source-diff`: destino do caminho que sumiu — plano

> **For agentic workers:** REQUIRED SUB-SKILL: Use devorb:implementing to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** `tools/source-diff.mjs` reports, for each tracked path that vanished from a source, where the file went and which source commit moved it.

**Architecture:** One new field, `movedPaths`, on the result `analyze()` already builds. For each entry of `missingPaths`, find the source commits that deleted it (`git log --diff-filter=D`, trees only), then read that one commit's diff against its first parent with rename detection and keep the renames whose old path is the missing path, or sits under it, and whose new path exists at the tip.

**Tech Stack:** Node ESM, `node:test` (`npm test`), `git` through the tool's own `git()` wrapper (`execFile`, no shell).

**Spec:** `docs/specs/2026-12-07-source-diff-destino-renomeacao-design.md`, approved by the owner on 2026-12-07 ("Aprovo, construa"). The owner asked to build right away, so this plan was not sent back for a second review; the seam and the task size are my calls.

## Global Constraints

- Branch `claude/source-diff-destino-renomeacao`, from `main` at `4c8146f`. No merge, no push to `main`, no version bump, no `CHANGELOG.md` entry.
- `missingPaths` keeps its exact meaning and values. `movedPaths` only adds.
- Do not edit `skills/evolving/` or `fusion/sources.json`.
- Source file names are third-party data: they travel only as `execFile` arguments, after `--`, with `GIT_LITERAL_PATHSPECS=1`.
- A git failure in the new lookup rejects the source like any other failure in the tool. No `catch` that hides it.
- No paid run (`tools/compare.mjs`, `claude plugin eval`).
- `npm test` green at the commit (today on `main`: `tests 282`, `fail 0`).

## Review Focus

- **A path that was never in the pin** (`gone/`): `movedPaths` is `[]`, no error. Test 4 below.
- **A file renamed twice in the range:** the first destination no longer exists at the tip, so no entry. Test 5 below.
- **A destination outside the safe alphabet:** it is reported and also listed in `oddPaths`. Test 6 below.
- **A real deletion:** `movedPaths` is `[]`, `missingPaths` still names the path. Test 3 below.
- **A rename done inside a merge commit:** no entry (known limit in the spec). Not tested: `git log` shows no diff for a merge, so the lookup finds no commit and returns `[]` by the same path as test 3.

---

### Task 1: `movedPaths` in the result of `sourceDiff`

**Files:**
- Modify: `tools/source-diff.mjs` (`analyze()`, and one helper above it)
- Test: `tests/source-diff.test.mjs` (new block after `// ---- missingPaths ----`)

**Seam:** `sourceDiff(source, { cacheDir })`, the exported function every existing test already goes through, with the `setup()` and `makeRemote()` fixtures of the test file.

**Interfaces:**
- Consumes: nothing from other tasks.
- Produces: `result.movedPaths: Array<{ path: string, movedTo: string, commit: string }>`, sorted by `path`, `[]` when nothing moved. `path` is the old file path in the source, `movedTo` the path at `result.to`, `commit` the full sha of the source commit that renamed it.

- [ ] **Step 1: Write the failing tests**

Six tests, modelled on `missingPaths keeps reporting a folder the source moved away, month after month`:

```js
// ---- movedPaths ----

const OTHER = 'alpha\nbeta\ngamma\ndelta\nepsilon\nzeta\n';

test('movedPaths names where a tracked file went and the commit that moved it', async () => {
  const { remote, cacheDir, source } = setup();
  const s = { ...source, paths: ['skills/a/SKILL.md'] };
  assert.deepEqual((await sourceDiff(s, { cacheDir })).movedPaths, []);
  const to = remote.mv('skills/a/SKILL.md', 'other/a/SKILL.md');
  const r = await sourceDiff(s, { cacheDir });
  assert.deepEqual(r.missingPaths, ['skills/a/SKILL.md']);
  assert.deepEqual(r.movedPaths, [{ path: 'skills/a/SKILL.md', movedTo: 'other/a/SKILL.md', commit: to }]);
  assert.deepEqual(r.oddPaths, []);
});

test('movedPaths lists every file of a tracked folder, each with its own commit', async () => {
  const { remote, cacheDir, source } = setup({ ...base(), 'skills/a/ref.md': OTHER, 'skills/keep.md': 'k' });
  const s = { ...source, paths: ['skills/a/'] };
  const c1 = remote.mv('skills/a/SKILL.md', 'other/a/SKILL.md');
  const c2 = remote.mv('skills/a/ref.md', 'other/a/ref.md');
  const r = await sourceDiff(s, { cacheDir });
  assert.deepEqual(r.missingPaths, ['skills/a/']);
  assert.deepEqual(r.movedPaths, [
    { path: 'skills/a/SKILL.md', movedTo: 'other/a/SKILL.md', commit: c1 },
    { path: 'skills/a/ref.md', movedTo: 'other/a/ref.md', commit: c2 },
  ]);
});

test('movedPaths is empty for a file the source really deleted', async () => {
  const { remote, cacheDir, source } = setup();
  const s = { ...source, paths: ['skills/a/SKILL.md'] };
  remote.commit({ 'unrelated.md': OTHER }, ['skills/a/SKILL.md']);
  const r = await sourceDiff(s, { cacheDir });
  assert.deepEqual(r.missingPaths, ['skills/a/SKILL.md']);
  assert.deepEqual(r.movedPaths, []);
});

test('movedPaths is empty for a path the pin never had', async () => {
  const { remote, cacheDir, source } = setup();
  remote.commit({ 'skills/a/SKILL.md': `${BODY}more\n` });
  const r = await sourceDiff({ ...source, paths: ['skills/', 'gone/'] }, { cacheDir });
  assert.deepEqual(r.missingPaths, ['gone/']);
  assert.deepEqual(r.movedPaths, []);
});

test('movedPaths never points at a destination that is gone at the tip', async () => {
  const { remote, cacheDir, source } = setup();
  const s = { ...source, paths: ['skills/a/SKILL.md'] };
  remote.mv('skills/a/SKILL.md', 'other/a/SKILL.md');
  remote.mv('other/a/SKILL.md', 'third/a/SKILL.md');
  const r = await sourceDiff(s, { cacheDir });
  assert.deepEqual(r.missingPaths, ['skills/a/SKILL.md']);
  assert.deepEqual(r.movedPaths, []);
});

test('a destination outside the safe alphabet is reported and listed in oddPaths', async () => {
  const { remote, cacheDir, source } = setup();
  const s = { ...source, paths: ['skills/a/SKILL.md'] };
  const to = remote.mv('skills/a/SKILL.md', 'other/a b;c.md');
  const r = await sourceDiff(s, { cacheDir });
  assert.deepEqual(r.movedPaths, [{ path: 'skills/a/SKILL.md', movedTo: 'other/a b;c.md', commit: to }]);
  assert.deepEqual(r.oddPaths, ['other/a b;c.md']);
});
```

- [ ] **Step 2: Run the tests to verify they fail**

Run: `node --test --test-name-pattern="movedPaths|safe alphabet is reported" tests/source-diff.test.mjs`
Expected: the six tests FAIL, because `movedPaths` is `undefined`.

- [ ] **Step 3: Implement `findMoved(g, from, to, missingPaths)` in `tools/source-diff.mjs` and call it from `analyze()`**

`async function findMoved(g, from, to, missingPaths): Promise<Array<{ path, movedTo, commit }>>`, where `g` is the `(args, opts) => git(...)` closure `analyze()` already has.

- `result` starts with `movedPaths: []`, so `sha-missing` and `from === to` return it empty.
- After the `from === to` return, when `missingPaths` is not empty: `movedPaths = await findMoved(...)`.
- Per missing path `p`: `log --no-renames --diff-filter=D --format=%H <from>..<to> -- <p>` lists the deleting commits without fetching blobs. Per commit `c`: `diff --name-status -z -M <c>^1 <c>` over the whole tree; keep `R` entries whose old path equals `p`, or starts with `p` when `p` ends in `/`; keep one only if `ls-tree --name-only <to> -- <new path>` prints something. Pathspec calls pass `env: { GIT_LITERAL_PATHSPECS: '1' }`.
- Sort by `path`. Add every `movedTo` that fails `SAFE_PATH` to `oddPaths`, which stays sorted and without duplicates.

- [ ] **Step 4: Run the tests to verify they pass**

Run: `npm test`
Expected: `fail 0`, and `tests` is 288 (282 plus the six new ones).

Run: `node tools/check-skills.mjs`
Expected: exit 0.

- [ ] **Step 5: Check against the real sources**

Run: `node tools/source-diff.mjs --json`
Expected, on this branch (cut from `main`, where `fusion/sources.json` still has the old paths): `gstack` has one `movedPaths` entry, `verify/SKILL.md.tmpl` to `build-check/SKILL.md.tmpl` at commit `9d758432eb1b8d18041eb3caa3d7ddac4b62866a`; `motion-ai-kit` has three, to `skills/animate/react.md`, `skills/animate/base-ui.md` and `skills/animate/SKILL.md`, at commit `371708ccc1c58baa0f2a19f86400c813bd517510`. Every other source has `movedPaths: []`. Exit 0.

- [ ] **Step 6: Commit**

```bash
git add tools/source-diff.mjs tests/source-diff.test.mjs docs/plans/2026-12-07-source-diff-destino-renomeacao.md
git commit -m "feat(source-diff): report where a missing path moved to"
```
