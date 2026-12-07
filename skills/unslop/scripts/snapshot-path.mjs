import { realpathSync, statSync } from "node:fs";
import { dirname, isAbsolute, relative, sep } from "node:path";
import { fileURLToPath } from "node:url";

// The real path of a file:// stylesheet to read from disk for the snapshot,
// or null to refuse. The list of hrefs comes from inside the page, which a
// hostile page can fake, so read only when the page itself is a file on
// disk (pageFile) and the sheet's real path, symlinks followed, is a .css
// file inside the real path of the page's folder.
export function localStylesheetPath(href, pageFile) {
  if (!pageFile) return null;
  try {
    if (new URL(href).protocol !== "file:") return null;
    const realTarget = realpathSync(fileURLToPath(href));
    const rel = relative(realpathSync(dirname(pageFile)), realTarget);
    if (rel === "" || rel === ".." || rel.startsWith(`..${sep}`) || isAbsolute(rel)) return null;
    if (!/\.css$/i.test(realTarget)) return null;
    return statSync(realTarget).isFile() ? realTarget : null;
  } catch {
    return null;
  }
}
