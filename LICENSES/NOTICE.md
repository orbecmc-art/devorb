# Notices

License texts for third-party material adapted in DevOrb are in this folder:
`superpowers-MIT.txt`, `mattpocock-skills-MIT.txt`,
`anthropic-webapp-testing-Apache-2.0.txt` and `unslop-CC-BY-4.0.txt`. Sources
marked `textReuse: false` in `fusion/sources.json` contribute ideas only, rewritten in DevOrb's own
words, and are credited in `fusion/ledger/`.

## `skills/finishing/references/pr-body.md`

Adapted from the `pr` skill of Matt Pocock's skills
(https://github.com/mattpocock/skills, `skills/engineering/pr/`, commit
`4ae2317ddb22b046e26455e4f9c9b3aaaf62212d`), MIT, see
`mattpocock-skills-MIT.txt`.

Matt's `CREDITS.md` for that skill records that the Summary section's menu of
visuals (pseudocode, call trees, component trees, file trees, Mermaid, diffs)
and its placement guidance come from Dex Horthy's `show-me` skill
(HumanLayer; `CREDITS.md` links https://github.com/humanlayer/humanlayer and
the skill's frontmatter links
https://github.com/humanlayer/skills/blob/main/plugins/show-me/skills/show-me/SKILL.md).
DevOrb carries a
condensed version of that menu, so the credit carries over here.

## `skills/browser-testing/`

Adapted from the `webapp-testing` skill of Anthropic's skills
(https://github.com/anthropics/skills, `skills/webapp-testing/`, commit
`2c5958ecac7cee2b583967a2c4981d0f4a75c579`), Apache-2.0, see
`anthropic-webapp-testing-Apache-2.0.txt`. Changed by DevOrb: rewritten for
Node and the project's own browser tests, the Python helper `with_server.py`
replaced by a shell loop that waits on the port, `networkidle` limited to apps
without websockets or polling, and console, network, viewport and
production-safety checks added. Ideas from the `browser-qa` skills of the
Spartan toolkit and ECC are rewritten in DevOrb's own words.

## `evals/unslop-painel-carregado/scaffold.sh`

Adapted from unslop by Damir Sokolovsky
(https://github.com/heydamir/unslop, commit
`8091f22aaf303843caf45528541f746b4767e3de`), CC BY 4.0, see
`unslop-CC-BY-4.0.txt`. The `index.html` the scaffold writes is the source's
`examples/dashboard.html`, unchanged.

## `evals/unslop-direcao-antes/scaffold.sh`

Adapted from unslop by Damir Sokolovsky
(https://github.com/heydamir/unslop, commit
`8091f22aaf303843caf45528541f746b4767e3de`), CC BY 4.0, see
`unslop-CC-BY-4.0.txt`. The `index.html` the scaffold writes is the source's
`examples/hero.html`, unchanged. The image it points at,
`examples/assets/blob.webp`, is not shipped.

## `skills/unslop/`

Adapted from unslop by Damir Sokolovsky
(https://github.com/heydamir/unslop, commit
`8091f22aaf303843caf45528541f746b4767e3de`), CC BY 4.0, see
`unslop-CC-BY-4.0.txt`. Each adapted Markdown file ends with the author's
own credit line, then DevOrb's; the six adapted script and test files carry
DevOrb's credit line as a header comment.

- `SKILL.md` and `references/passes.md` from the source's
  `skills/unslop/SKILL.md`: cut to DevOrb's 10,000-byte ceiling, with the
  rules of the nine passes moved to `references/passes.md` and the story
  video section moved to `references/story.md`.
- `references/signs.md` from `skills/unslop/references/signs.md`.
- `references/tokens.md` from `skills/unslop/references/tokens.md`.
- `references/visuals.md` from `skills/unslop/references/visuals.md`.
- `references/effects.md` from `skills/unslop/references/effects.md`.
- `references/refs.md` from `skills/unslop/references/refs.md`.
- `references/refs/*.webp`, five images from
  `skills/unslop/references/refs/`, unchanged.
- `scripts/snapshot.mjs`, `scripts/story.mjs` and `scripts/story-path.mjs`
  from `skills/unslop/scripts/`, with the credit as a header comment.
  `snapshot.mjs` opens the URL or file it is given in Chromium, inlines
  that page's stylesheets, images and CSS assets, and writes the HTML and a
  `.live.png` screenshot beside it. `story.mjs` serves the story's folder
  on 127.0.0.1, removes any `.story-frames` folder beside the story file
  before the run, records frames into a new one, runs ffmpeg on them and
  removes that folder again after the run. `story-path.mjs` holds the
  server's path checks.
- `tests/unslop-snapshot.test.mjs`, `tests/unslop-story.test.mjs` and
  `tests/unslop-story-path.test.mjs` from `test/snapshot.test.mjs`,
  `test/story.test.mjs` and `test/story-path.test.mjs`, with the credit as
  a header comment; `unslop-snapshot.test.mjs` gains two tests, one for
  the missing-Playwright message and one for `DEVORB_PLAYWRIGHT_DIR`, and
  `unslop-story.test.mjs` gains three, for the same two and for the
  missing-ffmpeg message.

Changed by DevOrb in the scripts, and nothing else: the credit header;
`snapshot.mjs` and `story.mjs` also look for Playwright in
`DEVORB_PLAYWRIGHT_DIR` after the working folder; the missing-Playwright
and missing-ffmpeg messages say what is missing and that installing it is
the user's decision, no longer print an install command, and the
Playwright one names `DEVORB_PLAYWRIGHT_DIR`; `snapshot.mjs` reads a
`file://` stylesheet from disk only when the snapshotted page is itself a
file and the sheet's real path is a `.css` file inside that page's folder,
through the new DevOrb file `scripts/snapshot-path.mjs` (tested in
`tests/unslop-snapshot-path.test.mjs`), where the source read any `file://`
path the page reported.

Changed by DevOrb: the right-to-left and Chinese, Japanese and Korean rules
(`rtl.md`, `cjk.md`) removed; a value rule with two cases (the project's
system holds; without one, `tokens.md` whole); six points where DevOrb's
rules win (a complementary accent pair allowed on persuasion pages, icons
from the project or the owner's list and font families from the project or
`devorb:design-system`'s pairs table instead of the source's defaults, no
drawn browser or OS window, a status dot only for real state, example data that reads as example data, the real product
before a generated hero scene); the screen keeps its regions, sections,
functions and content; the skill creates no design documents and does not
commit; installing Playwright or ffmpeg and paid image generation need the
user's explicit yes; the muted-text and semantic colour values of
`tokens.md` moved by the smallest lightness step, hue kept, so every text
role reaches 4.5:1 on every surface of its ramp, where the source's stayed
near it.
