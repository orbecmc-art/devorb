import { test } from "node:test";
import assert from "node:assert/strict";
import { mkdirSync, mkdtempSync, realpathSync, symlinkSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { pathToFileURL } from "node:url";
import { localStylesheetPath } from "../skills/unslop/scripts/snapshot-path.mjs";

// A page folder with a sub-folder, a file just outside it, a sibling folder
// whose name starts with the page folder's name, and a symlink inside the
// page folder that points outside.
const setup = () => {
  const base = realpathSync(mkdtempSync(join(tmpdir(), "unslop-snapshot-path-")));
  const site = join(base, "site");
  const sibling = join(base, "site-private");
  mkdirSync(join(site, "css"), { recursive: true });
  mkdirSync(sibling, { recursive: true });
  const page = join(site, "page.html");
  writeFileSync(page, "<!doctype html>");
  writeFileSync(join(site, "styles.css"), "body{}");
  writeFileSync(join(site, "css", "theme.css"), "h1{}");
  writeFileSync(join(base, "outside.css"), "secret");
  writeFileSync(join(sibling, "secret.css"), "secret");
  symlinkSync(join(base, "outside.css"), join(site, "link-out.css"));
  return { base, site, sibling, page };
};

const href = (path) => pathToFileURL(path).href;

test("a stylesheet beside the page is read", () => {
  const { site, page } = setup();
  assert.equal(localStylesheetPath(href(join(site, "styles.css")), page), join(site, "styles.css"));
});

test("a stylesheet in a sub-folder of the page's folder is read", () => {
  const { site, page } = setup();
  assert.equal(localStylesheetPath(href(join(site, "css", "theme.css")), page), join(site, "css", "theme.css"));
});

test("a stylesheet one folder above the page is refused", () => {
  const { site, page } = setup();
  assert.equal(localStylesheetPath(`${href(site)}/../outside.css`, page), null);
});

test("a system file like /etc/hosts is refused", () => {
  const { page } = setup();
  assert.equal(localStylesheetPath("file:///etc/hosts", page), null);
});

test("a symlink inside the page's folder that points outside is refused", () => {
  const { site, page } = setup();
  assert.equal(localStylesheetPath(href(join(site, "link-out.css")), page), null);
});

test("a sibling folder whose name starts with the page folder's name is refused", () => {
  const { sibling, page } = setup();
  assert.equal(localStylesheetPath(href(join(sibling, "secret.css")), page), null);
});

test("no file is read when the snapshotted page is a URL, not a file", () => {
  const { site } = setup();
  assert.equal(localStylesheetPath(href(join(site, "styles.css")), null), null);
});

test("a stylesheet that is not a file:// URL is refused", () => {
  const { page } = setup();
  assert.equal(localStylesheetPath("https://example.invalid/styles.css", page), null);
});

test("a folder inside the page's folder is not a stylesheet to read", () => {
  const { site, page } = setup();
  assert.equal(localStylesheetPath(href(join(site, "css")), page), null);
});

test("a malformed href returns null instead of throwing", () => {
  const { page } = setup();
  assert.equal(localStylesheetPath("file://%zz", page), null);
  assert.equal(localStylesheetPath("not a url", page), null);
  assert.equal(localStylesheetPath("file://remote-host/styles.css", page), null);
});
