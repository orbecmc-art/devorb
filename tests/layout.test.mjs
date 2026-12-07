import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, existsSync } from 'node:fs';

const read = (p) => JSON.parse(readFileSync(new URL(`../${p}`, import.meta.url), 'utf8'));
const exists = (p) => existsSync(new URL(`../${p}`, import.meta.url));

const plugin = read('.claude-plugin/plugin.json');
const market = read('.claude-plugin/marketplace.json');
const sources = read('fusion/sources.json');
const registry = read('fusion/skills.json');
const pkg = read('package.json');

test('plugin and marketplace agree', () => {
  assert.equal(plugin.name, 'devorb');
  assert.match(plugin.version, /^\d+\.\d+\.\d+$/);
  assert.equal(market.name, 'devorb');
  assert.equal(market.plugins[0].name, 'devorb');
  assert.equal(market.plugins[0].source, './');
  assert.equal(market.plugins[0].version, undefined);
});

test('package.json is private and carries no version', () => {
  assert.equal(pkg.private, true);
  assert.equal('version' in pkg, false);
});

test('sources are pinned to full commits', () => {
  for (const s of sources.sources) assert.match(s.lastAbsorbed, /^[0-9a-f]{40}$/);
});

test('new sources track only the folders chosen for fusion', () => {
  const paths = Object.fromEntries(sources.sources.map((s) => [s.name, s.paths]));
  assert.deepEqual(paths['karpathy-skills'], ['skills/karpathy-guidelines/']);
  assert.deepEqual(paths['anthropic-skills'], ['skills/webapp-testing/']);
  assert.deepEqual(paths['trailofbits-skills'], [
    'plugins/variant-analysis/skills/',
    'plugins/patching-bugs/skills/implement-patch/',
    'plugins/property-based-testing/skills/',
    'plugins/differential-review/skills/',
    'plugins/spec-to-code-compliance/skills/',
    'plugins/fp-check/skills/',
  ]);
  assert.deepEqual(paths['spartan-toolkit'], [
    'toolkit/skills/browser-qa/',
    'toolkit/skills/js-security-audit/',
    'toolkit/skills/service-debugging/',
  ]);
});

test('ecc tracks skill folders, or only SKILL.md when the folder holds a script', () => {
  const ecc = sources.sources.find((s) => s.name === 'ecc');
  assert.ok(ecc?.paths.length > 0);
  for (const p of ecc.paths) assert.match(p, /^skills\/[a-z0-9-]+\/(SKILL\.md)?$/);
});

test('no source tracks code the monthly cycle would refuse every time it changes', () => {
  for (const s of sources.sources) {
    for (const p of s.paths) assert.doesNotMatch(p, /\.(ts|js|mjs|cjs|sh|py|ps1|cmd)$/, `${s.name}: ${p}`);
  }
});

test('impeccable tracks its source, not the generated per-agent copies', () => {
  const impeccable = sources.sources.find((s) => s.name === 'impeccable');
  assert.ok(impeccable?.paths.length > 0);
  for (const p of impeccable.paths) assert.match(p, /^skill\//);
});

test('design sources only lend ideas', () => {
  const names = ['impeccable', 'hallmark', 'taste-skill', 'frontend-design', 'emil-skills', 'scroll-craft', 'paper-shaders', 'diagram-design', 'ui-ux-pro-max'];
  for (const name of names) {
    assert.equal(sources.sources.find((s) => s.name === name)?.textReuse, false, name);
  }
});

test('gstack tracks source files, never generated skills, folders or code', () => {
  const gstack = sources.sources.find((s) => s.name === 'gstack');
  assert.ok(gstack?.paths.length > 0);
  for (const p of gstack.paths) {
    assert.doesNotMatch(p, /\/$/, `${p}: a folder brings files regenerated with the shared preamble`);
    assert.doesNotMatch(p, /(^|\/)SKILL\.md$/, `${p}: generated from SKILL.md.tmpl`);
    assert.doesNotMatch(p, /\.(ts|js|mjs|sh|py)$/, `${p}: the cycle refuses scripts every month`);
  }
});

test('ecc and gstack only lend ideas, because parts of them derive from third parties', () => {
  for (const name of ['ecc', 'gstack']) {
    assert.equal(sources.sources.find((s) => s.name === name)?.textReuse, false, name);
  }
});

test('only permissive sources with a license file may lend text', () => {
  for (const s of sources.sources) {
    if (s.textReuse === false) continue;
    assert.match(s.license, /^(MIT|Apache-2\.0|CC-BY-4\.0)$/, s.name);
    assert.ok(s.licenseFile && exists(s.licenseFile), `${s.name}: license file`);
  }
});

test('security-audit is an automatic base skill that joins the bootstrap when done', () => {
  const s = registry['security-audit'];
  assert.equal(s?.invocation, 'auto');
  assert.equal(s.sector, undefined);
  assert.equal(s.bootstrap, 'when-done');
  assert.equal(s.ceilingTokens, 2500);
});

test('registry has the 3 mobile skills of the spec', () => {
  const mobile = Object.keys(registry).filter((name) => registry[name].sector === 'mobile').sort();
  assert.deepEqual(mobile, ['device-testing', 'mobile-release', 'native-app']);
  for (const name of mobile) {
    assert.equal(registry[name].invocation, 'auto', name);
    assert.equal(registry[name].ceilingTokens, 2500, name);
  }
});

test('mobile sources only lend ideas', () => {
  for (const name of ['expo-skills', 'android-skills', 'material-3-skill']) {
    assert.equal(sources.sources.find((s) => s.name === name)?.textReuse, false, name);
  }
});

test('design and web sources of 2026-12 only lend ideas and track only cited files', () => {
  const find = (name) => sources.sources.find((s) => s.name === name);
  for (const name of ['astryx', 'modern-web-guidance']) {
    assert.equal(find(name)?.textReuse, false, name);
    assert.equal(find(name).trackedForFusion, undefined, name);
  }
  assert.equal(find('astryx').paths.length, 12);
  const processPaths = ['.claude/skills/dense-compression-protocol.md', 'docs/contributing/cli-conventions.md', 'docs/contributing/pull-requests.md'];
  for (const p of processPaths) assert.ok(find('astryx').paths.includes(p), p);
  for (const p of find('astryx').paths.filter((p) => !processPaths.includes(p))) assert.match(p, /^docs\/(design|families|specs\/AST-\d{3}-[a-z-]+)\/[a-z-]+\.md$/, p);
  assert.equal(find('modern-web-guidance').paths.length, 20);
  for (const p of find('modern-web-guidance').paths) assert.match(p, /^skills\/modern-web-guidance\/guides\/[a-z-]+\/([a-z0-9-]+\.md)?$/, p);
});

test('security sources only lend ideas, and the offensive ones are not tracked', () => {
  const find = (name) => sources.sources.find((s) => s.name === name);
  for (const name of ['codex-security', 'claude-bughunter', 'claude-red', 'sapper-v2']) {
    assert.equal(find(name)?.textReuse, false, name);
    assert.match(find(name).lastAbsorbed, /^[0-9a-f]{40}$/, name);
  }
  assert.equal(find('codex-security').trackedForFusion, undefined);
  for (const name of ['claude-bughunter', 'claude-red', 'sapper-v2']) assert.equal(find(name).trackedForFusion, false, name);
  for (const p of find('codex-security').paths) assert.match(p, /^plugins\/codex-security\/.+\.md$/);
});

test('registry has the 20 base skills and the 6 design skills of the spec', () => {
  const design = Object.keys(registry).filter((name) => registry[name].sector === 'design');
  const base = Object.keys(registry).filter((name) => !registry[name].sector);
  assert.equal(base.length, 20);
  assert.deepEqual(design.sort(), ['design-system', 'diagram', 'motion', 'ui-review', 'unslop', 'visual-direction']);
  for (const name of design) {
    assert.equal(registry[name].ceilingTokens, 2500, name);
    assert.equal(registry[name].invocation, 'auto', name);
  }
  assert.equal(registry['using-devorb'].invocation, 'hook');
  assert.equal(registry.implementing.ceilingTokens, 5000);
  assert.equal(registry['browser-testing'].invocation, 'auto');
  assert.equal(registry['browser-testing'].level, 'light');
  assert.equal(registry['browser-testing'].ceilingTokens, 2500);
});

test('unslop lends text under CC BY 4.0 and tracks only its markdown', () => {
  const s = sources.sources.find((x) => x.name === 'unslop');
  assert.equal(s?.license, 'CC-BY-4.0');
  assert.equal(s.licenseFile, 'LICENSES/unslop-CC-BY-4.0.txt');
  assert.equal(s.textReuse, undefined);
  assert.equal(s.lastAbsorbed, '8091f22aaf303843caf45528541f746b4767e3de');
  assert.deepEqual(s.paths, [
    'skills/unslop/SKILL.md',
    'skills/unslop/references/signs.md',
    'skills/unslop/references/tokens.md',
    'skills/unslop/references/visuals.md',
    'skills/unslop/references/effects.md',
    'skills/unslop/references/refs.md',
  ]);
  assert.equal(registry.unslop.level, 'light');
});

// CC BY lets DevOrb lend text only while the credit stays: each such source needs an entry here.
const ccByCredits = {
  unslop: {
    files: ['SKILL.md', ...['passes', 'signs', 'tokens', 'visuals', 'effects', 'refs', 'story'].map((n) => `references/${n}.md`)].map((f) => `skills/unslop/${f}`),
    author: 'Part of unslop by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), CC BY 4.0. Keep this credit in copies and adaptations.',
    credit: 'Adapted from unslop by Damir Sokolovsky (https://github.com/heydamir/unslop, commit 8091f22, CC BY 4.0); changes are listed in LICENSES/NOTICE.md.',
    notice: '## `skills/unslop/`',
  },
};

test('a CC BY source lends text only when every adapted file ends with the credit to its author', () => {
  const text = (p) => readFileSync(new URL(`../${p}`, import.meta.url), 'utf8');
  const notice = text('LICENSES/NOTICE.md');
  for (const s of sources.sources) {
    if (s.license !== 'CC-BY-4.0' || s.textReuse === false) continue;
    assert.ok(ccByCredits[s.name], `${s.name}: CC BY source lends text without checked credit; add it to ccByCredits in tests/layout.test.mjs (adapted files, author's line, DevOrb's line, NOTICE heading) or set textReuse: false`);
  }
  for (const [name, c] of Object.entries(ccByCredits)) {
    const url = sources.sources.find((s) => s.name === name)?.url;
    assert.ok(url, `${name}: missing from fusion/sources.json`);
    for (const f of c.files) {
      assert.equal(text(f).trimEnd().split('\n').at(-1), c.credit, f);
      // The author's own line asks to be kept: it comes first, then a blank line, then DevOrb's.
      assert.deepEqual(text(f).trimEnd().split('\n').slice(-3), [c.author, '', c.credit], f);
    }
    assert.ok(notice.split('\n').includes(c.notice), `${name}: NOTICE section ${c.notice}`);
    const section = notice.slice(notice.indexOf(c.notice) + c.notice.length).split('\n## ')[0];
    assert.ok(section.includes(url), `${name}: NOTICE section mentions ${url}`);
  }
});

test('package.json sets the Node floor for the test glob', () => {
  assert.deepEqual(pkg.engines, { node: '>=22' });
});

test('every skill but the bootstrap triggers by itself', () => {
  for (const [name, s] of Object.entries(registry))
    assert.equal(s.invocation, name === 'using-devorb' ? 'hook' : 'auto', name);
});
