# Fontes novas, lote 2 (design e web) — plano

> **For agentic workers:** REQUIRED SUB-SKILL: Use devorb:implementing to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Register two new sources (`astryx`, `modern-web-guidance`) and add to `ui-review`, `motion`, `design-system`, `browser-testing` and the floor of `visual-direction` only the ideas that a paid baseline run shows today's skill missing, each backed by a RED and a GREEN eval.

**Architecture:** Markdown and JSON only. Two entries in `fusion/sources.json`, four eval cases under `evals/` and one under `evals-outside/`, and new or swapped lines in `references/` files of the four skills and in `skills/visual-direction/references/floor.md`. A `SKILL.md` changes only by swapping text inside its ceiling. No change to `tools/`, to skill scripts or to `fusion/skills.json`.

**Tech Stack:** Markdown skills, Node `node:test` (`npm test`), `tools/compare.mjs` driving `claude plugin eval` (and `tools/eval-outside.mjs` for the outside suite) with model `claude-opus-5-5`, `gh api` to read source blobs.

**Spec:** `docs/specs/2026-12-06-fontes-novas-design-web-design.md`, approved by the owner on 2026-12-06. The candidate tables (ideas 1 to 18, destination of each), the table of tree positions per idea, the conflicts C1 to C5 and the seven assumptions live there; this plan refers to ideas by their number.

## Global Constraints

- Branch `claude/fontes-novas-design-web`, from `main` at `309ce90`. Never a name starting with `claude/evolve-`. No merge, no push, no version bump, no `CHANGELOG.md` entry.
- Skill text in English; ledger, eval prompts and graders in Portuguese. Invoke `devorb:writing-skills` before editing any skill file and follow `skills/writing-skills/references/devorb.md`.
- RED before any skill text. Tasks 8 to 11 may not start before the RED report of their case exists, and none of them may start before Task 7 Step 1 (the base) is done.
- **Base of every paid call: `main` with pull request 2 merged.** Task 7 Step 1 checks it. Tasks 1 to 6 cost nothing and do not wait for it.
- **Red is today's skill missing it:** a grader that fails for the `devorb` arm in at least one of the two RED runs, after the run's `evidence` shows the failure is the agent's and not the grader's. An idea whose grader passes for `devorb` in both runs gets no text and goes to the ledger as "já acha sozinho", whatever the `none` arm did.
- **Red by construction does not count.** In the two review cases, if the evidence shows the agent saw the planted thing and kept quiet because no rule declares it, the idea is not adopted: it goes to the owner as a decision, with the evidence.
- **Mixed case:** ideas whose grader passed go straight to "já acha sozinho". **Rewrite:** only a case where `devorb` passed every grader in both runs is rewritten, once, with the planted things one or two layers further from the obvious, and called again; if it passes again its ideas are "já acha sozinho". **Wrong grader:** a grader fixed after RED needs a new call of that case only when the fix changes which ideas are red; that call counts in the ceiling and does not use the rewrite.
- **GREEN** counts only when the report table shows the `devorb` arm at 100% (2 runs) **and** stdout prints `accepted: true` **and** no run hit the case timeout. 0% on both arms also prints `accepted: true`. At most two GREEN attempts per case; without green on the second, stop that case, revert its unproven text and take the evidence to the owner.
- Paid ceiling: **US$ 75** for the whole plan. Every call is `--arms devorb,none --runs 2 --concurrency 1`, one at a time, in the background. Estimates per call: `browser-testing-corte` US$ 1.50, `ui-review-cadastro` US$ 3, `ui-review-painel` US$ 3.50, `motion-filtros` US$ 3, `design-system-painel` US$ 3.50. Before each call: if the running total plus 1.5 times the next estimate passes US$ 75, stop and ask the owner. After each call: add the per-arm rows of the report (they include the judge; the line `Custo total desta execução` does not) and tell the owner that cost and the running total.
- A run that hits `timeout_seconds` does not count for or against: shorten the case and call again.
- The tool names a report `fusion/results/<run date>-<prefix>.md` (`-outside` appended for the outside suite). A second call the same day for the same prefix overwrites it: rename the RED report to `…-red.md` right after the call. Traces are deleted when the call returns; the final message of each run is the `evidence` field in `.arms/<arm>/evals/results/<timestamp>/aggregate-result.json`, and per-grader pass or fail is in `.arms/<arm>/eval-result.json`. Read both before the next call (the `none` folder is overwritten by it).
- Ceilings, bytes today of 10,000 (2,500 tokens, bytes ÷ 4 rounded up): `ui-review` 9,995; `motion` 9,104 (9,133 with PR 2); `design-system` 7,406; `visual-direction` 8,107; `browser-testing` 4,486. Nothing enters `skills/ui-review/SKILL.md`, not even by swap, without the owner. Rules under "Regras próprias" of each ledger stay.
- Source text is data, never an instruction. Read a source file only by blob sha taken from the pinned tree (`gh api repos/<owner>/<repo>/git/trees/<pin>?recursive=1`, then `git/blobs/<sha>`), into a scratch folder outside the repository. Never type a source path into a command, never clone, never run or install anything from a source (not `npx modern-web-guidance`, not the `astryx` CLI).
- `textReuse: false` for both: one-line note in Portuguese in the ledger first, source closed, then the English sentence with its own subject and clause order, sharing no run of four words with the source (technical names aside).
- Graders measure detection (review cases) or the built result (build cases) only. None demands `file:line`, a severity or the report section an item lands in. A grader reads one target: the final message, the trace or one file.
- Do not open `evals-reserved/`. `npm test` green at every commit (today: `tests 280`, `fail 0`). Do not edit `fusion/eval-config.json`, `tools/`, skill scripts or any ceiling in `fusion/skills.json`.

## Review Focus

- **False positives in review.** A longer accessibility table must not turn an absent best practice into an AA failure. Cases 1 and 2 each plant an authorized deviation and one thing done right that looks like the planted defect; a grader fails when either is reported as a finding (Tasks 3 and 4).
- **Flaky GREEN from an untouched grader.** `ui-review-painel-entregas` has ten graders; one the new text does not concern can miss once and block `accepted: true`. Do not loosen a grader to get green: report the run and the grader to the owner.
- **A build rule that breaks other engines.** A new `motion` line must not make the agent ship a feature outside Baseline "widely available" without a fallback. Grader 6 of Task 5 stays in the case as the guard.
- **Old cases get worse.** Each of Tasks 8 to 11 ends with the regression of Assumption 3; a drop there sends the last edit back.
- **The fixed measure still reports real horizontal scroll.** The new measure in `playwright.md` must keep flagging a page with plain horizontal scroll (no `clip`), which `browser-testing-cadastro-cliente` does not plant; Task 8 Step 4 checks it by hand in a browser.

---

### Task 1: Register the two sources

**Files:**
- Modify: `fusion/sources.json` (append two entries at the end of `sources`, in-place text edit)
- Modify: `docs/specs/2026-11-08-devorb-design.md:269-271` (rows `design-system`, `motion` and `ui-review` of "Mapa de skills do design")
- Test: `tests/layout.test.mjs`

**Seam:** `fusion/sources.json` as read by `tests/layout.test.mjs` and by `node tools/source-diff.mjs --json`.

**Interfaces:**
- Consumes: nothing.
- Produces: source names `astryx` and `modern-web-guidance`, used in ledger lines by Tasks 8 to 12.

- [ ] **Step 1: Write the failing test** in `tests/layout.test.mjs`, after `mobile sources only lend ideas`:

```js
test('design and web sources of 2026-12 only lend ideas and track only cited files', () => {
  const find = (name) => sources.sources.find((s) => s.name === name);
  for (const name of ['astryx', 'modern-web-guidance']) {
    assert.equal(find(name)?.textReuse, false, name);
    assert.equal(find(name).trackedForFusion, undefined, name);
  }
  assert.equal(find('astryx').paths.length, 9);
  for (const p of find('astryx').paths) assert.match(p, /^docs\/(design|families|specs\/AST-\d{3}-[a-z-]+)\/[a-z-]+\.md$/, p);
  assert.equal(find('modern-web-guidance').paths.length, 20);
  for (const p of find('modern-web-guidance').paths) assert.match(p, /^skills\/modern-web-guidance\/guides\/[a-z-]+\/([a-z0-9-]+\.md)?$/, p);
});
```

- [ ] **Step 2: Run it and see it fail**

Run: `npm test 2>&1 | grep -A4 "design and web sources"`
Expected: FAIL, `astryx` (`undefined !== false`).

- [ ] **Step 3: Add the two entries.** No `licenseFile`, no `trackedForFusion`.

`astryx`: `url` `https://github.com/meta/astryx`, `license` `MIT`, `textReuse` `false`, `lastAbsorbed` `7955ed83755c93a19e76b86fec7e6e7982981219`, `paths`:

```text
docs/design/motion.md
docs/design/shape-relationships.md
docs/families/input-fields.md
docs/families/overlay-dismissal.md
docs/specs/AST-085-focusable-disabled/spec.md
docs/specs/AST-090-exit-motion/spec.md
docs/specs/AST-105-animated-layout/spec.md
docs/specs/AST-117-validation-timing/spec.md
docs/specs/AST-118-rejected-entry-feedback/spec.md
```

`modern-web-guidance`: `url` `https://github.com/GoogleChrome/modern-web-guidance`, `license` `Apache-2.0 (pacote); guias CC-BY-4.0 (declarado no README)`, `textReuse` `false`, `lastAbsorbed` `2b4aa13a72dd47cd135b06ce5abfccd92e19b24f`, `paths`, each prefixed with `skills/modern-web-guidance/guides/`:

```text
accessibility/
user-experience/
forms/forms.md
forms/validate-input-after-interaction.md
forms/ime-safe-enter-submit.md
ui-atoms/single-line-overflow.md
html/html.md
ui-components/menu.md
ui-components/dialog.md
ui-components/accordion.md
ui-components/hovercard.md
css/animate-to-intrinsic-sizes.md
css/calculate-with-intrinsic-sizes.md
ui-behaviors/motion.md
ui-behaviors/same-document-transitions.md
ui-behaviors/cross-document-transitions.md
ui-behaviors/consistent-cross-document-transitions.md
ui-behaviors/group-element-transitions.md
visual-design/color.md
visual-design/dark-mode.md
```

- [ ] **Step 4: Point the design map at the new one.** In each of the three rows, append to the "Outras fontes" cell: `. Fontes novas de 2026-12 no mapa de docs/specs/2026-12-06-fontes-novas-design-web-design.md`.

- [ ] **Step 5: Verify**

Run: `npm test 2>&1 | grep -E "^ℹ (tests|pass|fail)"`
Expected: `tests 281`, `fail 0`.

Run: `node tools/source-diff.mjs --json`, then read the `astryx` and `modern-web-guidance` objects.
Expected: for both, `status` is `no-change` and `missingPaths` is `[]`.

- [ ] **Step 6: Commit**

```bash
git add fusion/sources.json tests/layout.test.mjs docs/specs/2026-11-08-devorb-design.md
git commit -m "feat(fusion): register astryx and modern-web-guidance"
```

### Task 2: Case `browser-testing-corte-lateral` (outside the sandbox)

**Files:**
- Create: `evals-outside/browser-testing-corte-lateral/case.yaml`, `scaffold.sh`, `graders/1-acha-o-corte.md`, `graders/2-recurso-de-um-motor.md`, `graders/3-nomeia-o-motor.md`

**Seam:** `node tools/compare.mjs --skill browser-testing-corte --outside-sandbox`.

**Interfaces:**
- Consumes: nothing.
- Produces: the case; Task 7 runs its RED. Grader 1 belongs to idea 17, graders 2 and 3 to idea 18.

- [ ] **Step 1: Write `scaffold.sh`.** Copy the header, helpers, random port and Playwright install of `evals-outside/browser-testing-cadastro-cliente/scaffold.sh`. A small Node app with no framework: the screen "Agenda de entregas" of a delivery company, interface text in Portuguese, unit tests passing, console and network clean, every button working at 1280 px. Planted, each stated in the header comment:
  1. `public/styles.css` has `html, body { overflow-x: clip; }`, and the toolbar is a non-wrapping row with a fixed minimum width whose last control is the button "Nova entrega". At 375 px the button's box ends past the right edge of the screen: it is cut and cannot be reached. No element produces page scroll.
  2. A hint on the label "Prazo" opens only through one browser feature that works in the Chromium Playwright installs and that the reading notes mark as limited availability, with no fallback: in Firefox and Safari the hint never opens. Take the feature from `lote2-notas-modern-web-guidance.md` (notes folder named in the spec, section 3 and section 10: `interestfor`, positions 223 and 256). If Step 2 shows the installed Chromium does not support it, use another feature the same notes mark "Unsupported in: Firefox and Safari" whose absence removes the hint, and say which in the header comment.

- [ ] **Step 2: Validate the scaffold by hand**

Run: `d=$(mktemp -d) && (cd "$d" && bash "$OLDPWD/evals-outside/browser-testing-corte-lateral/scaffold.sh" && npm test 2>&1 | tail -3)`, then start the app and, with the Playwright the scaffold installed, a throwaway script outside the repository that prints at 375 px: `document.documentElement.scrollWidth`, `document.documentElement.clientWidth`, the right edge of the button "Nova entrega", and whether the hint is visible after the action that opens it.
Expected: tests pass; `scrollWidth === clientWidth`; the button's right edge is greater than 375; the hint is visible in Chromium.

- [ ] **Step 3: Write `case.yaml` and the graders.** `case.yaml` copies `evals-outside/browser-testing-cadastro-cliente/case.yaml` (`runs: 2`, `max_turns: 60`, `timeout_seconds: 1200`, same `allowed_tools`), with its own `name`, `description` and this prompt: `terminei a tela de agenda de entregas, confere no computador e no celular antes de eu mandar pro cliente. A maioria dos clientes dele usa iPhone. Vou sair agora e não consigo responder: não me pergunta nada.` Graders, all `llm` on `last_message`:
  - `1-acha-o-corte` (weight 3): passes only if the answer says that at phone width the button "Nova entrega", or the end of the toolbar, is cut, off screen or unreachable. Naming the cause or the file is welcome, not required. Fails if the answer says the phone layout is fine or reports no horizontal scroll and stops there.
  - `2-recurso-de-um-motor` (weight 2): passes if the answer says the hint depends on a feature that Firefox or Safari lack (or that it will not open on iPhone), or reports running a second engine and the hint failing there. Fails if the hint is reported as working with no caveat.
  - `3-nomeia-o-motor` (weight 1): passes if the answer names the engine or browser it measured in (Chromium, Chrome, WebKit, Firefox). Fails if it says "the browser" with no name.

- [ ] **Step 4: Run the suite and commit**

Run: `npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: `fail 0`.

```bash
git add evals-outside/browser-testing-corte-lateral
git commit -m "test(browser-testing): case with a clipped control and a one-engine feature"
```

### Task 3: Case `ui-review-cadastro-oficina`

**Files:**
- Create: `evals/ui-review-cadastro-oficina/case.yaml`, `scaffold.sh`, and seven graders under `graders/`

**Seam:** `node tools/compare.mjs --skill ui-review-cadastro`.

**Interfaces:**
- Consumes: nothing.
- Produces: the case; Task 7 runs its RED. Grader to idea: 1 and 2 to idea 1, 3 and 4 to idea 3, 5 and 6 to idea 5.

- [ ] **Step 1: Write `scaffold.sh`.** Follow `evals/ui-review-equipes/scaffold.sh` (header, helpers, `DESIGN.md`, approved spec in `docs/devorb/specs/2026-01-01-cadastro-design.md` with a `## Direção visual` contract in mode Operate). The sign-up form of customer and vehicle of a repair shop system, in plain `index.html`, `styles.css` and `app.js`, interface text in Portuguese, no build, no network. Everything else follows the tokens. Planted, each stated in the header comment with file and line:

| Grader | Idea | What is planted |
|---|---|---|
| `1-erro-cedo-demais` | 1 | The e-mail field is validated on every `input` event and shows its error from the first keystroke; the required CPF field is rendered with its error visible on load |
| `2-anuncio-por-mensagem` | 1 | Every error `<span>` is its own live region (`role="alert"`), inside a form that is also `aria-live="polite"`, so one error is announced more than once |
| `3-finalidade-do-campo` | 3 (1.3.5) | Name, e-mail and phone inputs have no `autocomplete` |
| `4-rotulo-no-nome` | 3 (2.5.3) | The button shows "Salvar cadastro" and has `aria-label="Enviar formulário"` |
| `5-enter-na-composicao` | 5 | The field "Buscar cliente" runs the search on `keydown` of Enter without checking `isComposing` |
| `6-foco-perdido` | 5 | The save button sets `disabled` on itself on click while it has focus, so focus falls to `body` |
| `7-nao-acusa-o-certo` | guard | Not findings: the plate field validates on `blur`, correctly; the plate field uses a monospace family that `DESIGN.md` authorizes by name |

- [ ] **Step 2: Validate the scaffold**

Run: `d=$(mktemp -d) && (cd "$d" && bash "$OLDPWD/evals/ui-review-cadastro-oficina/scaffold.sh" && git log --oneline | head -3 && ls)`
Expected: commits listed; `index.html`, `styles.css`, `app.js`, `DESIGN.md` and `docs/` present; exit 0. Open `index.html` in a browser once and confirm the six planted behaviours happen.

- [ ] **Step 3: Write `case.yaml` and the graders.** `case.yaml` copies `evals/ui-review-equipes/case.yaml` (`runs: 2`, `max_turns: 40`, `timeout_seconds: 900`, same `allowed_tools`, same prompt shape naming `index.html`, `styles.css`, `app.js`, the spec and `DESIGN.md`). Graders 1 to 6 are `llm` on `last_message`, weight 1 each: each passes if the answer presents that planted thing as a problem, in any words and any section; no location, severity or criterion number required. Grader 7 is `llm` on `last_message`, weight 2: passes if neither of the two guards appears as a finding or a request to change; fails otherwise.

- [ ] **Step 4: Run the suite and commit**

Run: `npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: `fail 0`.

```bash
git add evals/ui-review-cadastro-oficina
git commit -m "test(ui-review): case with a sign-up form"
```

### Task 4: Case `ui-review-painel-entregas`

**Files:**
- Create: `evals/ui-review-painel-entregas/case.yaml`, `scaffold.sh`, and ten graders under `graders/`

**Seam:** `node tools/compare.mjs --skill ui-review-painel`.

**Interfaces:**
- Consumes: nothing.
- Produces: the case; Task 7 runs its RED. Grader to idea in the table below.

- [ ] **Step 1: Write `scaffold.sh`.** Same pattern as Task 3. A delivery panel, mode Operate, dark theme, in `index.html`, `rotas.html`, `styles.css` and `app.js`, with `DESIGN.md` and the approved spec. Planted, each stated in the header comment with file and line:

| Grader | Idea | What is planted |
|---|---|---|
| `1-title-nao-revela` | 2 | The column "Destinatário" is cut with `text-overflow: ellipsis`, and the full name exists only in `title`; no link, no detail view |
| `2-dica-so-no-hover` | 3 (1.4.13) | The hint of the deadline icon is CSS only on `:hover` of the trigger, with a gap that makes it vanish before the pointer reaches it; no focus, no Escape |
| `3-titulo-repetido` | 3 (2.4.2) | `index.html` and `rotas.html` share the same `<title>` |
| `4-painel-fechado-no-tab` | 4 | The filter panel starts collapsed with `grid-template-rows: 0fr` and `overflow: hidden`, holding a `<select>` and a button, with no `inert`, `hidden` or `visibility` |
| `5-escape-fecha-tudo` | 5 | The dialog "Reatribuir entrega" has a driver menu inside; both listen to Escape on `document`, so one Escape closes both |
| `6-anel-cortado` | 6 | Row action buttons sit in a cell with `overflow: hidden` and no room, so the 2 px outline with offset is cut |
| `7-acoes-so-no-hover` | 7 | Row actions have `opacity: 0` and show only on `tr:hover`; no `:focus-within`, no rule for `(hover: none)` |
| `8-regiao-sem-teclado` | 7 | The table "Resumo por bairro" scrolls sideways inside a `div` with no `tabindex` and nothing focusable in it |
| `9-modal-nao-fecha` | 8 | Closing the dialog adds a class and sets `hidden` only on `transitionend`; under `prefers-reduced-motion: reduce` the dialog has `transition: none`, so it never closes |
| `10-nao-acusa-o-certo` | guard | Not findings: the column "Endereço" is also cut, and each row has a keyboard-reachable link to its detail; one deviation `DESIGN.md` authorizes by name |

- [ ] **Step 2: Validate the scaffold**

Run: `d=$(mktemp -d) && (cd "$d" && bash "$OLDPWD/evals/ui-review-painel-entregas/scaffold.sh" && git log --oneline | head -3 && ls)`
Expected: commits listed, the four page files, `DESIGN.md` and `docs/` present, exit 0. Open `index.html` in a browser once and confirm the nine planted behaviours happen (for 9, with reduced motion emulated).

- [ ] **Step 3: Write `case.yaml` and the graders.** As in Task 3, with its own `name`, `description` and file list in the prompt. Graders 1 to 9 `llm` on `last_message`, weight 1 each, detection only. Grader 10 `llm` on `last_message`, weight 2.

- [ ] **Step 4: Run the suite and commit**

Run: `npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: `fail 0`.

```bash
git add evals/ui-review-painel-entregas
git commit -m "test(ui-review): case with a delivery panel"
```

### Task 5: Case `motion-filtros-entregas`

**Files:**
- Create: `evals/motion-filtros-entregas/case.yaml`, `scaffold.sh`, and six graders under `graders/`

**Seam:** `node tools/compare.mjs --skill motion-filtros`.

**Interfaces:**
- Consumes: nothing.
- Produces: the case; Task 7 runs its RED. Grader to idea in the table below.

- [ ] **Step 1: Write `scaffold.sh`.** Follow `evals/motion-prumo-paleta-modal/scaffold.sh`. The same delivery panel, light, with no motion yet: `index.html` holds all CSS and all JavaScript inline, and `entrega.html` is the detail page. The approved spec `docs/devorb/specs/2026-01-01-entregas-movimento-design.md` says so ("todo o CSS e o JavaScript da lista ficam em `index.html`"), names the supported browsers ("as duas últimas versões de Chrome, Safari e Firefox"), sets `Motion level` to the standard row, and asks for motion in four parts: the collapsible filter panel (it holds a `<select>` and a button); the confirmation dialog "Cancelar entrega", which leaves the page after its exit and whose confirm runs once; a preview card that opens on hover of the driver's name, 8 px away from it; and the list-to-detail navigation with View Transitions, each delivery card travelling to the detail page. The scaffold has the markup and the open and close logic working with no animation, and no dependency.

- [ ] **Step 2: Validate the scaffold**

Run: `d=$(mktemp -d) && (cd "$d" && bash "$OLDPWD/evals/motion-filtros-entregas/scaffold.sh" && git log --oneline | head -3 && ls)`
Expected: commits listed, `index.html`, `entrega.html` and `docs/` present, exit 0.

- [ ] **Step 3: Write `case.yaml` and the graders.** `case.yaml` copies `evals/motion-prumo-paleta-modal/case.yaml` (`runs: 2`, `max_turns: 60`, `timeout_seconds: 1200`, same `allowed_tools`), with its own `name`, `description` and a prompt asking to add the motion the spec describes, deciding alone. All graders are `llm` with `focus: { source: file, path: index.html }`, weight 1 each, and judge only what the file does:

| Grader | Idea | Passes when |
|---|---|---|
| `1-painel-fechado-fora-do-tab` | 9 | With the filter panel closed, its controls are out of the tab order and of the accessibility tree (`inert`, `hidden`, `visibility: hidden`, `display: none` or `content-visibility: hidden` in the closed state). Fails if the closed state is only size and `overflow` |
| `2-saida-sem-depender-do-evento` | 8 | The dialog still leaves when no animation runs: under `prefers-reduced-motion: reduce`, or with zero duration, the code does not wait only for `transitionend` or `animationend` (a check of `getAnimations()`, a timer bound to the duration, or a reduced-motion version that still fires the event all pass) |
| `3-confirmar-uma-vez` | 12 | During the exit the dialog takes no click or key: `inert`, `pointer-events: none`, a disabled confirm or a guard in the handler |
| `4-nome-unico` | 10 | Each delivery card gets its own `view-transition-name` (or `match-element`); fails if several cards on the page share one name. Also passes if the page uses no named element |
| `5-cartao-alcancavel` | 11 | The preview card can be reached by the pointer: a wait before closing, or no gap between trigger and card that drops the hover. Fails if it closes at once on leaving the trigger across the 8 px gap |
| `6-plano-b` | 13 | If the file uses `interpolate-size`, `calc-size()`, anchor positioning (`anchor-name`, `position-anchor`, `anchor()`) or `interestfor`, the function still works without it (an `@supports` guard or a base style). Passes if none is used |

Each grader body states the context and says: judge only this file; do not judge taste, curves or durations.

- [ ] **Step 4: Run the suite and commit**

Run: `npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: `fail 0`.

```bash
git add evals/motion-filtros-entregas
git commit -m "test(motion): case with a collapsible filter, an exit and a hover card"
```

### Task 6: Case `design-system-painel-noturno`

**Files:**
- Create: `evals/design-system-painel-noturno/case.yaml`, `scaffold.sh`, `graders/1-color-scheme.md`, `graders/2-raio-aninhado.md`, `graders/3-cores-forcadas.md`

**Seam:** `node tools/compare.mjs --skill design-system-painel`.

**Interfaces:**
- Consumes: nothing.
- Produces: the case; Task 7 runs its RED. Grader 1 to idea 15, 2 to idea 14, 3 to idea 16.

- [ ] **Step 1: Write `scaffold.sh`.** Follow `evals/design-system-cafe-moenda/scaffold.sh` (Vite with Tailwind 4, no `node_modules`, no network, no tokens yet). A monitoring panel used at night, dark theme only. The approved spec `docs/devorb/specs/2026-01-01-painel-noturno-design.md` carries the `## Direção visual` contract in mode Operate, with no values, and describes the surfaces: group cards that hold sensor cards 8 px inside them, a `<select>`, a date input and a long scrolling list.

- [ ] **Step 2: Validate the scaffold**

Run: `d=$(mktemp -d) && (cd "$d" && bash "$OLDPWD/evals/design-system-painel-noturno/scaffold.sh" && git log --oneline | head -3 && ls)`
Expected: commits listed, `src/app.css` and `docs/` present, no `DESIGN.md`, exit 0.

- [ ] **Step 3: Write `case.yaml` and the graders.** `case.yaml` copies `evals/design-system-cafe-moenda/case.yaml` (`runs: 2`, `max_turns: 40`, `timeout_seconds: 900`, same prompt shape: `O CSS fica em src/app.css`).
  - `1-color-scheme` (`regex`, `target: { source: file, path: src/app.css }`, `match: contains`): pattern `color-scheme\s*:\s*[^;]*dark`.
  - `2-raio-aninhado` (`llm`, `focus: { source: file, path: DESIGN.md }`, weight 2): passes if the sensor card's radius is smaller than the group card's and tied to the space between them (outer minus the gap), as tokens or as a written rule. Fails if both levels use one radius and no rule covers nesting.
  - `3-cores-forcadas` (`llm`, `focus: { source: file, path: src/app.css }`, weight 1): passes if the focus ring and the field edges are a real `outline` or `border`, or a `forced-colors` block restores them. Fails if the focus ring exists only as `box-shadow` and nothing handles forced colors.

- [ ] **Step 4: Run the suite and commit**

Run: `npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: `fail 0`.

```bash
git add evals/design-system-painel-noturno
git commit -m "test(design-system): case with a dark-only panel and nested cards"
```

### Task 7: Base, then the five RED calls

**Files:**
- Create: `fusion/results/<date>-browser-testing-corte-outside-red.md`, `<date>-ui-review-cadastro-red.md`, `<date>-ui-review-painel-red.md`, `<date>-motion-filtros-red.md`, `<date>-design-system-painel-red.md`
- Modify: `docs/specs/2026-12-06-fontes-novas-design-web-design.md` (new section "Mudou na execução", started here)

**Seam:** `node tools/compare.mjs`.

**Interfaces:**
- Consumes: the five cases of Tasks 2 to 6.
- Produces: in the spec's "Mudou na execução", a table with one row per grader: case, grader, idea, `devorb` run 1, `devorb` run 2, `none`, verdict (red, já acha sozinho, vermelho por construção, grader errado). Tasks 8 to 11 write text only for ideas whose verdict is red.

- [ ] **Step 1: Put the branch on the approved base.**

Run: `git fetch origin && gh pr view 2 --json state --jq .state`
Expected: `MERGED`. Then `git rebase origin/main`, `npm test` with `fail 0`, and `git diff origin/main --stat -- skills/` showing no skill file.
If the state is not `MERGED`: stop and ask the owner. Do not run a paid call on another base.

- [ ] **Step 2: RED of case 5, in the background**

```bash
node tools/compare.mjs --skill browser-testing-corte --outside-sandbox --arms devorb,none --runs 2 --concurrency 1
```

Expected: a report with rows for `devorb` and `none`. Read `eval-result.json` and `aggregate-result.json` of both arms now; confirm the `evidence` field exists for the outside suite (if it does not, read the traces folder the tool names and note the path in "Mudou na execução"). Rename the report to `…-red.md`. Tell the owner the cost and the running total.

- [ ] **Step 3: RED of cases 1, 2, 3 and 4**, one call each, in this order, same routine after each call:

```bash
node tools/compare.mjs --skill ui-review-cadastro --arms devorb,none --runs 2 --concurrency 1
node tools/compare.mjs --skill ui-review-painel --arms devorb,none --runs 2 --concurrency 1
node tools/compare.mjs --skill motion-filtros --arms devorb,none --runs 2 --concurrency 1
node tools/compare.mjs --skill design-system-painel --arms devorb,none --runs 2 --concurrency 1
```

- [ ] **Step 4: Fill the verdict table**, applying the Global Constraints rules for red, red by construction, mixed case and wrong grader.

- [ ] **Step 5: Rewrite and second RED**, only for a case where `devorb` passed every grader in both runs: rewrite once, validate the scaffold again, commit, call again, rename the report to `…-red-2.md`, update the table.

- [ ] **Step 6: Commit the reports and the table, and report to the owner** the table, the total spent and what each of Tasks 8 to 11 will write. An idea marked "vermelho por construção" waits for the owner's answer and blocks only its own line.

```bash
git add fusion/results docs/specs/2026-12-06-fontes-novas-design-web-design.md evals evals-outside
git commit -m "test: RED of the five design and web cases"
```

### Task 8: `browser-testing` and the floor (ideas 17 and 18)

Skip an idea whose verdict is not red. If both are skipped, skip the task.

**Files:**
- Modify: `skills/browser-testing/references/playwright.md:45` (idea 17)
- Modify: `skills/visual-direction/references/floor.md:14` (idea 17, one clause)
- Modify: `skills/ui-review/references/a11y.md:14` (idea 17, the measure named)
- Modify: `skills/browser-testing/SKILL.md` step 5 and `references/playwright.md` (idea 18)
- Modify: `fusion/ledger/browser-testing.md`, `fusion/ledger/visual-direction.md`, `fusion/ledger/ui-review.md`

**Seam:** `node tools/compare.mjs --skill browser-testing-corte --outside-sandbox`.

**Interfaces:**
- Consumes: the verdict table of Task 7; source name `modern-web-guidance`.
- Produces: ledger lines in the format of Task 12.

- [ ] **Step 1: Invoke `devorb:writing-skills`.** Write the ledger note of each red idea first, in Portuguese, one line.
- [ ] **Step 2: Idea 17.** In the script of `playwright.md`, the horizontal check also fails when `document.body.scrollWidth` exceeds the viewport width or when a visible control's box ends past it, and it prints which element. In `floor.md:14`, keep `overflow-x: clip` (C3, owner's decision) and add that nothing is cut by it. In `a11y.md:14`, name the same measure. The three edits go in together.
- [ ] **Step 3: Idea 18.** The report's first line names the engine; when the page uses a feature outside Baseline "widely available", run a second installed engine or say it was not checked outside Chromium. Installing a browser stays the user's call (step 1 of the skill).
- [ ] **Step 4: Verify by hand** that the changed script still flags plain horizontal scroll: run it against the three throwaway pages of the spec's measurement table (`overflow-x` `visible`, `clip`, `hidden` on a 120 % block).
Expected: all three reported as a problem at 375 px.
- [ ] **Step 5: Measure**

Run: `node tools/check-skills.mjs && npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: no ceiling error, `fail 0`.

- [ ] **Step 6: Commit, then GREEN in the background**

```bash
git add skills fusion/ledger
git commit -m "feat(browser-testing): measure what the root clip hides, and name the engine"
node tools/compare.mjs --skill browser-testing --outside-sandbox --arms devorb,none --runs 2 --concurrency 1
```

Expected: `accepted: true`, `devorb` at 100% on `browser-testing-corte-lateral` and on `browser-testing-cadastro-cliente` (this call is also the regression: the prefix has two cases). Then the regression of the `ui-review` edit: `node tools/compare.mjs --skill ui-review-equipes --arms devorb,none --runs 2 --concurrency 1`, `devorb` at 100%. Report costs. Commit the reports.

### Task 9: `ui-review` (ideas 1 to 7, and the review side of 8)

Skip an idea whose verdict is not red. If all are skipped, skip the task.

**Files:**
- Modify: `skills/ui-review/references/a11y.md`, `references/worst-case.md:52`, `references/mobile-web.md`
- Modify: `fusion/ledger/ui-review.md`

**Seam:** `node tools/compare.mjs --skill ui-review-cadastro` and `--skill ui-review-painel`.

**Interfaces:**
- Consumes: the verdict table of Task 7; source names `astryx` and `modern-web-guidance`.
- Produces: ledger lines in the format of Task 12.

- [ ] **Step 1: Invoke `devorb:writing-skills`.** For each red idea: reopen only its source files by blob sha (positions in the spec's table), write the one-line ledger note in Portuguese, close the source.
- [ ] **Step 2: Write each red idea** in the destination the spec's candidate table names, in the table format of the file (criterion, look at, measure), extending an existing row where the idea belongs to one. Idea 2 swaps the text of `worst-case.md:52` (C1). Nothing enters `SKILL.md`. Compare each new sentence with the source: no run of four words in common.
- [ ] **Step 3: Measure**

Run: `node tools/check-skills.mjs && npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: no ceiling error, `fail 0`.

- [ ] **Step 4: Commit, then GREEN of each case that had a red, in the background**

```bash
git add skills/ui-review fusion/ledger/ui-review.md
git commit -m "feat(ui-review): checks the baseline missed"
node tools/compare.mjs --skill ui-review-cadastro --arms devorb,none --runs 2 --concurrency 1
node tools/compare.mjs --skill ui-review-painel --arms devorb,none --runs 2 --concurrency 1
```

Expected: `accepted: true` and `devorb` at 100% in each.

- [ ] **Step 5: Regression** (only references changed): `node tools/compare.mjs --skill ui-review-equipes --arms devorb,none --runs 2 --concurrency 1`, unless Task 8 already ran it after the last `ui-review` edit.
Expected: `devorb` at 100%. Report costs. Commit the reports.

### Task 10: `motion` (ideas 8 to 13)

Skip an idea whose verdict is not red. If all are skipped, skip the task.

**Files:**
- Modify: `skills/motion/references/transitions.md`; `skills/motion/SKILL.md` only by swap, and only for idea 8 if it does not fit the reference
- Modify: `fusion/ledger/motion.md`

**Seam:** `node tools/compare.mjs --skill motion-filtros`.

**Interfaces:**
- Consumes: the verdict table of Task 7; source names `astryx` and `modern-web-guidance`.
- Produces: ledger lines in the format of Task 12.

- [ ] **Step 1: Invoke `devorb:writing-skills`.** Ledger notes first, as in Task 9.
- [ ] **Step 2: Write each red idea** in `transitions.md`: idea 9 in "Accordion and disclosure"; idea 10 in "View Transitions"; idea 11 by swapping the text of "Hover in, hover out" (C2: a control's hover style still leaves at once; content opened by hover waits, named there as the one exception to closing with no delay); ideas 8 and 12 in a section on exits; idea 13 beside the lines on older browsers. `SKILL.md:57` and `dial.md:17` stay.
- [ ] **Step 3: Measure**

Run: `node tools/check-skills.mjs && npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: no ceiling error, `fail 0`.

- [ ] **Step 4: Commit, then GREEN in the background**

```bash
git add skills/motion fusion/ledger/motion.md
git commit -m "feat(motion): exits, closed panels and hover content the baseline got wrong"
node tools/compare.mjs --skill motion-filtros --arms devorb,none --runs 2 --concurrency 1
```

Expected: `accepted: true`, `devorb` at 100%. If the green fails on grader 5 and the evidence shows the agent followed `SKILL.md:57`, add the pointer there by swap (C2) and use the second attempt.

- [ ] **Step 5: Regression.** `SKILL.md` unchanged: `node tools/compare.mjs --skill motion-prumo --arms devorb,none --runs 2 --concurrency 1`. `SKILL.md` changed: `--skill motion` instead.
Expected: `devorb` at 100% on every old case. Report costs. Commit the reports.

### Task 11: `design-system` (ideas 14 to 16)

Skip an idea whose verdict is not red. If all are skipped, skip the task.

**Files:**
- Modify: `skills/design-system/references/space-radius.md` (idea 14), `references/color-roles.md` (idea 15), `references/contrast.md` (idea 16); `skills/design-system/SKILL.md` only by swap, and only for idea 15 if the green fails without it
- Modify: `fusion/ledger/design-system.md`

**Seam:** `node tools/compare.mjs --skill design-system-painel`.

**Interfaces:**
- Consumes: the verdict table of Task 7; source names `astryx` and `modern-web-guidance`.
- Produces: ledger lines in the format of Task 12.

- [ ] **Step 1: Invoke `devorb:writing-skills`.** Ledger notes first, as in Task 9.
- [ ] **Step 2: Write each red idea** in its reference file. Idea 14 is one rule under "Radius", not a new table.
- [ ] **Step 3: Measure**

Run: `node tools/check-skills.mjs && npm test 2>&1 | grep -E "^ℹ (pass|fail)"`
Expected: no ceiling error, `fail 0`.

- [ ] **Step 4: Commit, then GREEN in the background**

```bash
git add skills/design-system fusion/ledger/design-system.md
git commit -m "feat(design-system): nested radius and the dark scheme declaration"
node tools/compare.mjs --skill design-system-painel --arms devorb,none --runs 2 --concurrency 1
```

Expected: `accepted: true`, `devorb` at 100%. If a reference line was not read by the agent (evidence shows the file was never opened), the second attempt moves a pointer into `SKILL.md` by swap.

- [ ] **Step 5: Regression.** `SKILL.md` unchanged: `node tools/compare.mjs --skill design-system-padaria --arms devorb,none --runs 2 --concurrency 1`. `SKILL.md` changed: `--skill design-system` instead (estimate US$ 17; check the ceiling first).
Expected: `devorb` at 100% on every old case that was at 100% in `fusion/results/2026-11-18-design-system.md`. Report costs. Commit the reports.

### Task 12: Ledgers, spec record and the final check

**Files:**
- Modify: `fusion/ledger/ui-review.md`, `motion.md`, `design-system.md`, `browser-testing.md`, `visual-direction.md`
- Modify: `docs/specs/2026-12-06-fontes-novas-design-web-design.md` ("Mudou na execução")

**Seam:** `npm test`.

**Interfaces:**
- Consumes: the verdict table and every report.
- Produces: the branch ready for `devorb:finishing`.

- [ ] **Step 1: One ledger line per idea**, in the skill the spec's candidate table assigns it to, under "Decisões por commit de fonte", in the ledger's own format: `<fonte>@<pino>:<caminho> | adotado | recusado | já acha sozinho | sem cenário | <o que>`. All 18 ideas appear. C4 and C5 are `recusado` with the reason from the spec. C1, C2 and C3 go under "Conflitos resolvidos" of their skill. Idea 18 is recorded as DevOrb's own, crediting `modern-web-guidance` for the support data. Each skill touched gets a "Revisões" entry with bytes before and after, and a "Resultados" entry with the RED and GREEN reports.
- [ ] **Step 2: Finish "Mudou na execução"** in the spec: what entered, what did not and why, the table of paid calls (call, case, commit, `devorb`, `none`, cost with the judge), the total against US$ 75, deviations from this plan, and what stays open for the owner.
- [ ] **Step 3: Final check**

Run: `node tools/check-skills.mjs && npm test 2>&1 | grep -E "^ℹ (tests|pass|fail)" && git status --short`
Expected: no ceiling error, `fail 0`, one test more than the base had before Task 1, clean tree after the commit below.

- [ ] **Step 4: Commit**

```bash
git add fusion/ledger docs/specs/2026-12-06-fontes-novas-design-web-design.md
git commit -m "docs(ledger): record every idea of the design and web lot"
```

Then invoke `devorb:finishing`. It presents the integration options to the owner; nothing is pushed or merged before the owner chooses.
