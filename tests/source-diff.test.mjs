import { test } from 'node:test';
import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { createHash } from 'node:crypto';
import { mkdtempSync, mkdirSync, writeFileSync, rmSync, existsSync, readdirSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { createServer } from 'node:net';
import { join, dirname } from 'node:path';
import { pathToFileURL } from 'node:url';
import { sourceDiff, runCli } from '../tools/source-diff.mjs';

// Isolate from the machine: no inherited GIT_* variables, no global or system git
// config (signing programs, hook paths, url rewrites). Applies to the tool too.
for (const k of Object.keys(process.env)) if (k.startsWith('GIT_')) delete process.env[k];
const NULL_DEVICE = process.platform === 'win32' ? 'NUL' : '/dev/null';
process.env.GIT_CONFIG_GLOBAL = NULL_DEVICE;
process.env.GIT_CONFIG_SYSTEM = NULL_DEVICE;

const tmp = (p) => mkdtempSync(join(tmpdir(), `devorb-sd-${p}-`));

function git(cwd, ...args) {
  return execFileSync('git', args, {
    cwd,
    encoding: 'utf8',
    env: {
      ...process.env,
      GIT_AUTHOR_NAME: 't',
      GIT_AUTHOR_EMAIL: 't@t',
      GIT_COMMITTER_NAME: 't',
      GIT_COMMITTER_EMAIL: 't@t',
    },
  }).trim();
}

// A local "remote" served over file:// so the partial clone path is really exercised.
function makeRemote(initial) {
  const dir = tmp('remote');
  git(dir, 'init', '-q', '-b', 'main');
  git(dir, 'config', 'uploadpack.allowFilter', 'true');
  git(dir, 'config', 'core.autocrlf', 'false');
  const remote = {
    dir,
    url: pathToFileURL(dir).href,
    commit(write = {}, remove = [], msg = 'c') {
      for (const [p, body] of Object.entries(write)) {
        mkdirSync(dirname(join(dir, p)), { recursive: true });
        writeFileSync(join(dir, p), body);
      }
      for (const p of remove) rmSync(join(dir, p));
      git(dir, 'add', '-A');
      git(dir, 'commit', '-q', '-m', msg);
      return git(dir, 'rev-parse', 'HEAD');
    },
    mv(from, to) {
      mkdirSync(dirname(join(dir, to)), { recursive: true });
      git(dir, 'mv', from, to);
      git(dir, 'commit', '-q', '-m', 'mv');
      return git(dir, 'rev-parse', 'HEAD');
    },
  };
  remote.first = remote.commit(initial);
  return remote;
}

const BODY = 'line one\nline two\nline three\nline four\nline five\nline six\n';
const base = () => ({ 'skills/a/SKILL.md': BODY, 'README.md': 'r' });
const goneUrl = () => pathToFileURL(join(tmp('gone'), 'nope')).href;

function setup(initial = base(), extra = {}) {
  const remote = makeRemote(initial);
  const cacheDir = tmp('cache');
  const source = {
    name: 'src',
    url: remote.url,
    lastAbsorbed: remote.first,
    paths: ['skills/', 'hooks/', 'plugins/'],
    ...extra,
  };
  return { remote, cacheDir, source, run: () => sourceDiff(source, { cacheDir }) };
}

test('no new commits', async () => {
  const { remote, run } = setup();
  const r = await run();
  assert.equal(r.status, 'no-change');
  assert.deepEqual(r.files, []);
  assert.equal(r.from, remote.first);
  assert.equal(r.to, remote.first);
  assert.equal(r.name, 'src');
  assert.equal(r.textReuse, true);
});

test('textReuse false is reported', async () => {
  const { run } = setup(base(), { textReuse: false });
  assert.equal((await run()).textReuse, false);
});

test('change in a tracked path', async () => {
  const { remote, run } = setup();
  const to = remote.commit({ 'skills/a/SKILL.md': BODY + 'more\n' });
  const r = await run();
  assert.equal(r.status, 'changed');
  assert.deepEqual(r.files, [{ path: 'skills/a/SKILL.md', change: 'M' }]);
  assert.equal(r.to, to);
  assert.deepEqual(r.newSkills, []);
});

test('change outside tracked paths', async () => {
  const { remote, run } = setup();
  remote.commit({ 'README.md': 'changed' });
  const r = await run();
  assert.equal(r.status, 'no-change');
  assert.deepEqual(r.files, []);
});

test('new skill folder', async () => {
  const { remote, run } = setup();
  remote.commit({ 'skills/b/SKILL.md': 'b', 'skills/b/notes.md': 'n' });
  assert.deepEqual((await run()).newSkills, ['skills/b']);
});

test('new skill in a nested path', async () => {
  const { remote, run } = setup();
  remote.commit({ 'plugins/x/skills/b/SKILL.md': 'b' });
  assert.deepEqual((await run()).newSkills, ['plugins/x/skills/b']);
});

test('new file in an existing skill is not a new skill', async () => {
  const { remote, run } = setup();
  remote.commit({ 'skills/a/extra.md': 'x' });
  const r = await run();
  assert.deepEqual(r.files, [{ path: 'skills/a/extra.md', change: 'A' }]);
  assert.deepEqual(r.newSkills, []);
});

test('hooks and scripts are flagged', async () => {
  const { remote, run } = setup();
  remote.commit({
    'hooks/session-start': 'x',
    'skills/a/scripts/x.sh': 'x',
    'skills/a/run.py': 'x',
    'skills/a/notes.md': 'x',
  });
  const r = await run();
  assert.deepEqual(r.scriptsOrHooks, ['hooks/session-start', 'skills/a/run.py', 'skills/a/scripts/x.sh']);
});

test('tracked file deleted', async () => {
  const { remote, run } = setup({ ...base(), 'skills/a/scripts/old.sh': 'x' });
  remote.commit({}, ['skills/a/scripts/old.sh']);
  const r = await run();
  assert.deepEqual(r.files, [{ path: 'skills/a/scripts/old.sh', change: 'D' }]);
  assert.deepEqual(r.scriptsOrHooks, ['skills/a/scripts/old.sh']);
});

test('rename reports the new path everywhere', async () => {
  const { remote, run } = setup({ ...base(), 'skills/a/old.sh': BODY });
  remote.mv('skills/a/old.sh', 'skills/a/scripts/new.sh');
  const r = await run();
  assert.deepEqual(r.files, [{ path: 'skills/a/scripts/new.sh', change: 'R' }]);
  assert.deepEqual(r.scriptsOrHooks, ['skills/a/scripts/new.sh']);
});

test('rewritten history', async () => {
  const { remote, cacheDir, source } = setup();
  const r = await sourceDiff({ ...source, lastAbsorbed: 'f'.repeat(40) }, { cacheDir });
  assert.equal(r.status, 'sha-missing');
  assert.deepEqual(r.files, []);
  assert.equal(r.to, remote.first);
});

test('lastAbsorbed that looks like an option is sha-missing, not passed to git', async () => {
  const { cacheDir, source } = setup();
  const r = await sourceDiff({ ...source, lastAbsorbed: '--output=x' }, { cacheDir });
  assert.equal(r.status, 'sha-missing');
});

test('second call with the same cacheDir fetches', async () => {
  const { remote, cacheDir, run } = setup();
  await run();
  assert.ok(existsSync(cacheDir));
  const to = remote.commit({ 'skills/a/SKILL.md': BODY + 'new\n' });
  const r = await run();
  assert.equal(r.status, 'changed');
  assert.equal(r.to, to);
});

// Sandboxes (claude plugin eval) refuse writes to any `.git/config`, so the cache must be bare.
const cacheRepos = (cacheDir) => readdirSync(cacheDir).filter((n) => n !== '.no-hooks').map((n) => join(cacheDir, n));

test('the cache is a bare repository', async () => {
  const { remote, cacheDir, run } = setup();
  await run();
  remote.commit({ 'skills/a/SKILL.md': BODY + 'new\n' });
  assert.equal((await run()).status, 'changed'); // the fetch path too
  const [repo, ...rest] = cacheRepos(cacheDir);
  assert.deepEqual(rest, []);
  assert.equal(existsSync(join(repo, '.git')), false);
  assert.equal(git(repo, 'rev-parse', '--is-bare-repository'), 'true');
});

test('a non-bare cache left by an older version is never used', async () => {
  const { remote, cacheDir, source, run } = setup();
  const decoy = makeRemote({ 'skills/d/SKILL.md': 'decoy' }); // fetching the old dir would report this commit
  const old = join(cacheDir, `src-${createHash('sha1').update(source.url).digest('hex').slice(0, 8)}`);
  git(cacheDir, 'clone', '-q', '--no-checkout', decoy.url, old);
  const to = remote.commit({ 'skills/a/SKILL.md': BODY + 'new\n' });
  const r = await run();
  assert.equal(r.status, 'changed');
  assert.equal(r.to, to);
  const bare = cacheRepos(cacheDir).filter((d) => d !== old);
  assert.equal(bare.length, 1);
  assert.equal(git(bare[0], 'rev-parse', '--is-bare-repository'), 'true');
});

test('unreachable source rejects naming the source', async () => {
  await assert.rejects(
    sourceDiff({ name: 'ghost', url: goneUrl(), lastAbsorbed: 'a'.repeat(40), paths: ['skills/'] }, { cacheDir: tmp('cache') }),
    /ghost/,
  );
});

function cliSetup(sources, cacheDir = tmp('cache')) {
  const dir = tmp('cli');
  const sourcesFile = join(dir, 'sources.json');
  writeFileSync(sourcesFile, JSON.stringify({ sources }));
  let out = '';
  let err = '';
  return {
    sourcesFile,
    cacheDir,
    out: (s) => { out += s; },
    err: (s) => { err += s; },
    get stdout() { return out; },
    get stderr() { return err; },
  };
}

test('--json skips ponytail', async () => {
  const { source } = setup();
  const ponytail = { name: 'ponytail', url: goneUrl(), trackedForFusion: false, lastAbsorbed: 'a'.repeat(40), paths: ['skills/'] };
  const io = cliSetup([source, ponytail]);
  const code = await runCli(['--json'], io);
  assert.equal(code, 0);
  assert.deepEqual(JSON.parse(io.stdout).map((r) => r.name), ['src']);
  assert.equal(io.stderr, '');
});

test('--json prints reachable results, reports the failed source and exits non-zero', async () => {
  const { source } = setup();
  const ghost = { name: 'ghost', url: goneUrl(), lastAbsorbed: 'a'.repeat(40), paths: ['skills/'] };
  const io = cliSetup([ghost, source]);
  const code = await runCli(['--json'], io);
  assert.notEqual(code, 0);
  assert.deepEqual(JSON.parse(io.stdout).map((r) => r.name), ['src']);
  assert.match(io.stderr, /ghost/);
});

test('history rewritten after a warm cache is sha-missing too', async () => {
  const { remote, cacheDir, source } = setup();
  const pinned = remote.commit({ 'skills/a/SKILL.md': BODY + 'pinned\n' });
  const pin = { ...source, lastAbsorbed: pinned };
  assert.equal((await sourceDiff(pin, { cacheDir })).status, 'no-change'); // warms the cache
  git(remote.dir, 'reset', '-q', '--hard', remote.first);
  const rewritten = remote.commit({ 'skills/a/SKILL.md': BODY + 'rewritten\n' });
  const r = await sourceDiff(pin, { cacheDir });
  assert.equal(r.status, 'sha-missing');
  assert.deepEqual(r.files, []);
  assert.equal(r.to, rewritten);
});


// ---- hostile file names, --show / --diff, oddPaths ----

const DOLLAR = 'skills/a/$(echo pwned).md';
const QUOTE = "skills/a/q'; echo pwned; '.md";
const SPACE = 'skills/a/with space.md';

function hostileSetup() {
  const s = setup();
  s.remote.commit({ [DOLLAR]: 'dollar body\n', [QUOTE]: 'quote body\n', [SPACE]: 'space body\n', 'skills/a/zz.md': 'z\n' });
  return s;
}
const cli = async (source, cacheDir, args) => {
  const io = cliSetup([source], cacheDir);
  const code = await runCli(args, io);
  return { code, stdout: io.stdout, stderr: io.stderr };
};
const noPwned = (...dirs) => {
  for (const d of [process.cwd(), ...dirs]) assert.equal(existsSync(join(d, 'pwned')), false, `pwned in ${d}`);
};

test('oddPaths lists changed paths outside the safe alphabet, and files are sorted', async () => {
  const { run } = hostileSetup();
  const r = await run();
  assert.deepEqual(r.oddPaths, [DOLLAR, QUOTE, SPACE].sort());
  const paths = r.files.map((f) => f.path);
  assert.deepEqual(paths, [...paths].sort());
});

test('oddPaths is empty for plain names', async () => {
  const { remote, run } = setup();
  remote.commit({ 'skills/a/new-file_1.v2@x+y.md': 'x' });
  assert.deepEqual((await run()).oddPaths, []);
});

test('--show and --diff take hostile names as data, never through a shell', async () => {
  const { remote, source, cacheDir, run } = hostileSetup();
  const { files } = await run();
  for (const [path, body] of [[DOLLAR, 'dollar body'], [QUOTE, 'quote body'], [SPACE, 'space body']]) {
    const idx = files.findIndex((f) => f.path === path);
    assert.ok(idx >= 0);
    const shown = await cli(source, cacheDir, ['--show', 'src', String(idx)]);
    assert.equal(shown.code, 0);
    assert.equal(shown.stdout, `${body}\n`);
    assert.equal(shown.stderr, '');
    const diff = await cli(source, cacheDir, ['--diff', 'src', String(idx)]);
    assert.equal(diff.code, 0);
    assert.ok(diff.stdout.includes(`\n+${body}\n`), diff.stdout);
    assert.ok(!diff.stdout.includes('zz.md'));
  }
  noPwned(remote.dir, cacheDir);
});

test('--show of a deleted file prints nothing, notes on stderr, exits 0', async () => {
  const { remote, source, cacheDir, run } = setup({ ...base(), 'skills/a/old.md': 'old' });
  remote.commit({}, ['skills/a/old.md']);
  const { files } = await run();
  const idx = files.findIndex((f) => f.path === 'skills/a/old.md');
  const r = await cli(source, cacheDir, ['--show', 'src', String(idx)]);
  assert.equal(r.code, 0);
  assert.equal(r.stdout, '');
  assert.match(r.stderr, /deleted/);
  const d = await cli(source, cacheDir, ['--diff', 'src', String(idx)]);
  assert.equal(d.code, 0);
  assert.match(d.stdout, /^-old$/m);
});

test('--show and --diff reject unknown source, bad index and unchanged source', async () => {
  const { remote, source, cacheDir } = setup();
  const unchanged = await cli(source, cacheDir, ['--show', 'src', '0']);
  assert.notEqual(unchanged.code, 0);
  assert.equal(unchanged.stdout, '');
  assert.match(unchanged.stderr, /src.*no-change/);
  remote.commit({ 'skills/a/x.md': 'x' });
  for (const args of [
    ['--show', 'nope', '0'],
    ['--show', 'src', '5'],
    ['--diff', 'src', '-1'],
    ['--diff', 'src', 'abc'],
    ['--diff', 'src', '0.5'],
    ['--show', 'src'],
    ['--show'],
  ]) {
    const r = await cli(source, cacheDir, args);
    assert.notEqual(r.code, 0, args.join(' '));
    assert.equal(r.stdout, '', args.join(' '));
    assert.notEqual(r.stderr, '', args.join(' '));
  }
});

// ---- missingPaths ----

test('missingPaths reports a path that never existed, even when from equals to', async () => {
  const { remote, cacheDir, source } = setup();
  const s = { ...source, paths: ['skills/', 'gone/'] };
  const r = await sourceDiff(s, { cacheDir });
  assert.equal(r.status, 'no-change');
  assert.equal(r.from, r.to);
  assert.deepEqual(r.missingPaths, ['gone/']);
  assert.deepEqual((await sourceDiff(s, { cacheDir })).missingPaths, ['gone/']);
  void remote;
});

test('missingPaths keeps reporting a folder the source moved away, month after month', async () => {
  const { remote, cacheDir, source } = setup({ ...base(), 'skills/keep.md': 'k' }); // skills/ itself survives
  const s = { ...source, paths: ['skills/a/', 'skills/'] };
  assert.deepEqual((await sourceDiff(s, { cacheDir })).missingPaths, []);
  const to = remote.mv('skills/a/SKILL.md', 'other/a/SKILL.md');
  const r1 = await sourceDiff(s, { cacheDir });
  assert.deepEqual(r1.missingPaths, ['skills/a/']);
  assert.equal(r1.status, 'changed');
  const r2 = await sourceDiff({ ...s, lastAbsorbed: to }, { cacheDir }); // absorbed, nothing new
  assert.equal(r2.status, 'no-change');
  assert.deepEqual(r2.missingPaths, ['skills/a/']);
});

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
  assert.equal('movedPathsError' in r, false);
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

test('movedPaths names the newest rename when the same path was renamed twice', async () => {
  const { remote, cacheDir, source } = setup();
  const s = { ...source, paths: ['skills/a/SKILL.md'] };
  remote.mv('skills/a/SKILL.md', 'other/b.md');
  remote.commit({ 'skills/a/SKILL.md': OTHER });
  const to = remote.mv('skills/a/SKILL.md', 'third/c.md');
  const r = await sourceDiff(s, { cacheDir });
  assert.deepEqual(r.movedPaths, [{ path: 'skills/a/SKILL.md', movedTo: 'third/c.md', commit: to }]);
});

test('a failed rename lookup leaves the result as it was and says why in movedPathsError', async () => {
  const { remote, cacheDir, source } = setup();
  const s = { ...source, paths: ['skills/a/SKILL.md'] };
  // Renamed out of `paths` and edited in the same commit: only the whole-tree lookup needs blobs.
  mkdirSync(join(remote.dir, 'other/a'), { recursive: true });
  git(remote.dir, 'mv', 'skills/a/SKILL.md', 'other/a/SKILL.md');
  writeFileSync(join(remote.dir, 'other/a/SKILL.md'), `${BODY}edited\n`);
  git(remote.dir, 'add', '-A');
  git(remote.dir, 'commit', '-q', '-m', 'mv and edit');
  process.env.GIT_NO_LAZY_FETCH = '1';
  let r;
  try {
    r = await sourceDiff(s, { cacheDir });
  } finally {
    delete process.env.GIT_NO_LAZY_FETCH;
  }
  assert.deepEqual(r.missingPaths, ['skills/a/SKILL.md']);
  assert.deepEqual(r.movedPaths, []);
  assert.equal(typeof r.movedPathsError, 'string');
  assert.notEqual(r.movedPathsError, '');
});

// ---- input validation ----

test('a source without paths is rejected, naming it', async () => {
  const { source, cacheDir } = setup();
  for (const paths of [undefined, [], 'skills/', [''], [3]]) {
    await assert.rejects(sourceDiff({ ...source, paths }, { cacheDir }), /src.*paths/);
  }
});

test('--json rejects an empty sources list and a malformed file, with nothing on stdout', async () => {
  for (const content of ['{"sources":[]}', '{"sources":', '{}', '[]']) {
    const io = cliSetup([]);
    writeFileSync(io.sourcesFile, content);
    assert.notEqual(await runCli(['--json'], io), 0, content);
    assert.equal(io.stdout, '', content);
    assert.notEqual(io.stderr, '', content);
  }
});

// ---- timeout ----

test('a hung source times out, naming the source', async () => {
  const sockets = [];
  const server = createServer((s) => sockets.push(s)); // accepts, never answers
  await new Promise((resolve) => server.listen(0, '127.0.0.1', resolve));
  try {
    const url = `http://127.0.0.1:${server.address().port}/hung.git`;
    await assert.rejects(
      sourceDiff({ name: 'hung', url, lastAbsorbed: 'a'.repeat(40), paths: ['skills/'] }, { cacheDir: tmp('cache'), timeoutMs: 700 }),
      /hung.*timed out/,
    );
  } finally {
    for (const s of sockets) s.destroy();
    server.close();
  }
});
