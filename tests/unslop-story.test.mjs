// Adapted from unslop by Damir Sokolovsky (https://github.com/heydamir/unslop, commit 8091f22, CC BY 4.0); changes are listed in LICENSES/NOTICE.md.
import { test } from "node:test";
import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import { mkdirSync, mkdtempSync, writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const script = join(dirname(fileURLToPath(import.meta.url)), "..", "skills", "unslop", "scripts", "story.mjs");
const STEPS_ERROR = /needs <meta name="unslop-steps"/;
const FRAME_ERROR = /unslop-frame must be three numbers/;

// A tiny story page. The meta tag under test is spliced into the head;
// everything else stays the same, so only the meta handling can change the outcome.
const story = (meta) =>
  `<!doctype html><html><head><meta charset="utf-8">${meta}` +
  `<style>body{margin:0;background:#141415;color:#ededed}.card{padding:24px}</style>` +
  `</head><body><div class="card"><h1>Hello</h1></div></body></html>`;

const run = (meta) => {
  const dir = mkdtempSync(join(tmpdir(), "unslop-story-"));
  const file = join(dir, "story.html");
  writeFileSync(file, story(meta));
  // 20s is plenty to get past the meta checks; on a machine with Playwright
  // installed a valid story would keep rendering after that, so a timeout
  // kill there still proves the meta was accepted.
  return spawnSync(process.execPath, [script, file, join(dir, "out.mp4")], { encoding: "utf8", timeout: 20_000 });
};

// Passing this means the script got past the meta checks. It may then fail
// at the ffmpeg or Playwright check on a machine without them, or be killed
// by the timeout while rendering, or finish with a saved video — all fine.
const pastMeta = (result) => !STEPS_ERROR.test(result.stderr ?? "") && !FRAME_ERROR.test(result.stderr ?? "");

test("missing unslop-steps meta fails with a clear error", () => {
  const result = run("");
  assert.equal(result.status, 1);
  assert.match(result.stderr, STEPS_ERROR);
});

test("empty unslop-steps meta fails with a clear error", () => {
  const result = run('<meta name="unslop-steps" content="">');
  assert.equal(result.status, 1);
  assert.match(result.stderr, STEPS_ERROR);
});

const goodMeta = (steps = "Spacing, Color") => `<meta name="unslop-steps" content="${steps}">`;

test("meta tag with content before name is accepted", () => {
  assert.ok(pastMeta(run('<meta content="Spacing, Color" name="unslop-steps">')), "reversed attributes were rejected");
});

test("meta tag with single quotes is accepted", () => {
  assert.ok(pastMeta(run(`<meta name='unslop-steps' content='Spacing, Color'>`)), "single quotes were rejected");
});

test("meta tag with an extra attribute between name and content is accepted", () => {
  assert.ok(pastMeta(run('<meta data-x="1" name="unslop-steps" content="Spacing, Color">')), "extra attribute was rejected");
});

test("uppercase meta tag and attribute names are accepted", () => {
  assert.ok(pastMeta(run('<META NAME="unslop-steps" CONTENT="Spacing, Color">')), "uppercase meta was rejected");
});

const badFrames = [
  ["two numbers", "0 0"],
  ["a non-number", "0 0 abc"],
  ["a zero width", "0 0 0"],
  ["a negative width", "0 0 -960"],
  ["four numbers", "0 0 960 100"],
  ["an empty value", ""],
];

for (const [label, value] of badFrames) {
  test(`unslop-frame with ${label} fails fast with a clear error`, () => {
    const result = run(`${goodMeta()}<meta name="unslop-frame" content="${value}">`);
    assert.equal(result.status, 1, `expected a fast failure, got status ${result.status}`);
    assert.match(result.stderr, FRAME_ERROR);
    assert.match(result.stderr, new RegExp(`got "${value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}"`));
  });
}

test("a valid unslop-frame is accepted", () => {
  assert.ok(pastMeta(run(`${goodMeta()}<meta name="unslop-frame" content="0 0 960">`)), "valid frame was rejected");
});

test("no unslop-frame tag falls back to the default frame", () => {
  assert.ok(pastMeta(run(goodMeta())), "missing frame tag was rejected");
});

test("a story file that does not exist fails with a clear error, not a stack trace", () => {
  const dir = mkdtempSync(join(tmpdir(), "unslop-story-"));
  const result = spawnSync(process.execPath, [script, join(dir, "missing.html"), join(dir, "out.mp4")], { encoding: "utf8", timeout: 20_000 });
  assert.equal(result.status, 1);
  assert.match(result.stderr, /no story file at/);
  assert.doesNotMatch(result.stderr, /ENOENT/);
});

// A valid story in a fresh folder, for the Playwright and ffmpeg checks.
const validStory = () => {
  const dir = mkdtempSync(join(tmpdir(), "unslop-story-"));
  const file = join(dir, "story.html");
  writeFileSync(file, story(goodMeta()));
  return { dir, file };
};

// The script tries the folder it lives in, then the working folder, before
// DEVORB_PLAYWRIGHT_DIR; when Playwright resolves from either, the two
// Playwright tests below cannot produce the case they check.
const playwrightResolves = (cwd) =>
  ["playwright", "playwright-core"].some((name) =>
    [script, join(cwd, "package.json")].some((from) => {
      try {
        createRequire(from).resolve(name);
        return true;
      } catch {
        return false;
      }
    }),
  );

// --play skips the ffmpeg check, so only the Playwright lookup is in the way.
test("without Playwright it exits 1 and does not tell anyone to install it", (t) => {
  const { file } = validStory();
  const cwd = mkdtempSync(join(tmpdir(), "unslop-nopw-"));
  if (playwrightResolves(cwd)) return t.skip("Playwright resolves from the repo or the working folder");
  const r = spawnSync(process.execPath, [script, file, "--play"], { cwd, encoding: "utf8", timeout: 20_000, env: { ...process.env, DEVORB_PLAYWRIGHT_DIR: "" } });
  assert.equal(r.status, 1);
  assert.match(r.stderr, /Playwright is not installed here/);
  assert.match(r.stderr, /DEVORB_PLAYWRIGHT_DIR/);
  assert.doesNotMatch(r.stderr, /npm install|npx playwright/);
});

test("it finds Playwright in DEVORB_PLAYWRIGHT_DIR", (t) => {
  const { file } = validStory();
  const pw = mkdtempSync(join(tmpdir(), "unslop-pw-"));
  mkdirSync(join(pw, "node_modules/playwright"), { recursive: true });
  writeFileSync(join(pw, "node_modules/playwright/package.json"), '{"name":"playwright","main":"index.js"}');
  writeFileSync(join(pw, "node_modules/playwright/index.js"), 'exports.chromium={launch(){throw new Error("STUB_PLAYWRIGHT")}};');
  const cwd = mkdtempSync(join(tmpdir(), "unslop-cwd-"));
  if (playwrightResolves(cwd)) return t.skip("Playwright resolves from the repo or the working folder");
  const r = spawnSync(process.execPath, [script, file, "--play"], { cwd, encoding: "utf8", timeout: 20_000, env: { ...process.env, DEVORB_PLAYWRIGHT_DIR: pw } });
  assert.match(r.stderr, /STUB_PLAYWRIGHT/);
});

test("without ffmpeg on the PATH it exits 1 and does not tell anyone to install it", () => {
  const { dir, file } = validStory();
  const r = spawnSync(process.execPath, [script, file, join(dir, "out.mp4")], { encoding: "utf8", timeout: 20_000, env: { ...process.env, PATH: "" } });
  assert.equal(r.status, 1);
  assert.match(r.stderr, /ffmpeg is not installed/);
  assert.match(r.stderr, /Installing it is your decision/);
  assert.doesNotMatch(r.stderr, /brew install|apt install|apt-get install/);
});
