# Tokens

Who sets the values, two cases only:

- **The project has a system** (`DESIGN.md`, or a spec's `## Direção visual`): its values hold in every pass. Keep them and fix only how they are used; this file does not apply.
- **No system:** this file, whole, is the starting set: ramps, scales, radii, depth, motion. Do not mix it with the tables of `devorb:design-system` or `devorb:motion`. The direction may move a value inside a range.

Whatever the case, the accent, icon, family, frame, status and example-data rules below hold.

## Spacing scale

4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96, 128

- Inside a control: 4 to 12
- Between related items, like rows in a list: 2 to 8
- Between groups, like a label and its list or two cards: 12 to 24
- Between sections: 32 to 64, landing sections 80 to 128
- Row heights: 32 compact, 36 default, 40 to 44 touch
- Hero: 96 to 128 from the navigation to the headline on desktop, 48 to 64 on mobile

## App layout

- Navigation: the kind the screen already has. A sidebar, when there is one, 240 to 280 wide; a top bar or page header 56 to 64 tall.
- Content fluid with page padding 24 to 32, capped around 1440 to 1600.
- Navigation rows 32 to 36, gap 2 to 4, section labels 24 above and 8 below.
- Stat cards in a row share one height, usually 3 or 4 compact cards per row on desktop, numbers only.
- The main chart spans at least two thirds of the content width and is 280 to 360 tall. A second data block next to it is a list or table, narrower, not another chart.
- The screen fills the viewport. No drawn browser or operating-system window around it.

## Neutral ramps

For apps and dashboards use graphite, or a ramp just as grey, for every surface. For landing pages pick the ramp whose tint matches the world in the direction. Warm suits paper, wood, food, craft and anything human. Ink suits night, sky, water and anything technical. You can tint your own ramp the same way, keeping saturation very low, so a surface never reads as a colour on its own.

### Dark

| Role | Graphite | Warm | Ink |
| --- | --- | --- | --- |
| Deepest surface, like a sidebar | #0f0f10 | #12110f | #07080d |
| Page background | #141415 | #161513 | #0b0d14 |
| Card | #19191b | #1c1a18 | #11141c |
| Raised, like an active row or input | #232325 | #262421 | #1a1e28 |
| Hairline | primary text at 8% | primary text at 8% | primary text at 8% |
| Primary text | #ededed | #efe9de | #eef0f5 |
| Secondary text | #a1a1a6 | #aaa398 | #a3a9b8 |
| Muted text and icons | #85858b | #8a847a | #7a8296 |

### Light

| Role | Graphite | Warm | Ink |
| --- | --- | --- | --- |
| Page background | #fafafa | #f7f4ee | #f5f7fa |
| Card | #ffffff | #fdfbf7 | #ffffff |
| Raised, like an active row or input | #f4f4f5 | #efe9df | #eceff4 |
| Hairline | primary text at 8% | primary text at 8% | primary text at 8% |
| Primary text | #171717 | #1f1b16 | #111827 |
| Secondary text | #525252 | #5e554a | #4b5565 |
| Muted text and icons | #737373 | #7b7266 | #6b7487 |

Muted text is for meta and captions only, and reaches 4.5:1 on its surface. Body text uses primary or secondary.

Semantic colours, toned to sit inside any ramp: positive #4cc38a on dark and #16a34a on light, negative #e5484d on dark and #dc2626 on light.

## Accent

- In an app or panel: one accent. On a persuasion page: one accent, or a complementary pair with one hue leading per section.
- Keep a real brand colour. A violet-to-blue or any other hue-to-hue glow gradient is slop, not a brand colour, unless the user says otherwise.
- Without a brand colour, take it from the world. Warm worlds suit amber, coral or ember orange. Cool worlds suit cobalt, teal or a clear sky blue. Natural worlds suit moss or sage. Avoid the purple-to-blue family unless the brand really is purple.
- Text on the accent reaches 4.5:1. Darken the accent or use dark text when it does not.
- The accent covers a few percent of the screen: the primary action, the selection and one key figure.

## Buttons

- Hero buttons 44 to 48 tall, navigation buttons 32 to 36, padding 16 to 20 on the sides.
- Primary on dark: an off-white from the ramp with dark text, or the accent. Primary on light: the primary text colour as a fill with white text, or the accent.
- Secondary: the raised surface with a hairline, primary text.
- A soft top highlight like `inset 0 1px 0 rgba(255,255,255,0.12)` on dark buttons gives depth without a glow.

## Type families

The families the project already has. With none, or with a default nobody chose that does not fit the character, pick from the owner's list in `devorb:visual-direction`'s `references/ui-sources.json`, by the character in the direction. One interface family, plus at most one partner: a mono for figures and meta, or a display face for large headlines only. A display serif never goes on labels or buttons.

## Type scale

| Use | Size | Line height | Weight |
| --- | --- | --- | --- |
| Small labels, meta, counts | 12 | 16 | 400 |
| Secondary text, captions | 13 to 14 | 20 | 400 |
| Body, nav items | 14 to 15 | 20 to 22 | 400 to 500 |
| Logo wordmark | 16 to 18 | 1 | 500 to 600 |
| Hero subhead | 18 to 20 | 28 to 30 | 400, secondary colour, at most 36rem wide |
| Card figures | 28 to 32 | 1 | 500, tabular |
| Page title | 28 to 36 | 1.15 | 400 to 500 |
| Hero headline | 56 to 72 desktop, 36 to 44 mobile | 1.02 to 1.08 | 400 to 500 |

Letter spacing is 0 for anything under 16px; slightly positive, like 0.01em, is fine for small muted text. Display text from 40px can go to -0.02em, and from 56px to -0.03em.

## Radius

| Element | Radius |
| --- | --- |
| Keycap, tag, small button | 4 to 6 |
| Row, input, button | 8 to 10 |
| Card | 12 to 16 |
| Panel | 14 to 20 |

Nested radius: inner = outer − padding, never below 4. A 16px card with 8px padding holds items with an 8px radius.

## Icons

The set the project already has; with none, a set from the owner's list in `devorb:visual-direction`'s `references/ui-sources.json`. 16 or 18px, stroke 1.5, colour of the muted or secondary text role, 8 to 10px gap to the label.

## Status and example data

- A status dot, live badge or "last synced" time appears only when something real measures it.
- Example data: varied values, plausible units, uneven dates, names that are clearly examples (`exemplo.com`, "Cliente Exemplo").

## Depth

- Dark: surface steps plus a hairline. An active row can carry `inset 0 1px 0 rgba(255,255,255,0.12)` as a top highlight.
- Light: `0 1px 2px rgba(0,0,0,0.05)` for small things, `0 8px 24px rgba(0,0,0,0.06)` for floating ones.

## Motion

One easing curve for everything, `cubic-bezier(0.22, 1, 0.36, 1)`.

| Use | Duration |
| --- | --- |
| Hover, press, toggles | 120 to 180ms |
| Menus, popovers, tooltips | 160 to 220ms |
| Entrances, sheets, layout changes | 300 to 500ms |
| Stagger between items | 40 to 60ms, at most six items |

- Rise distance on enter: 6 to 12px. Press scale: 0.97 to 0.98.
- Transition colour, background, border, opacity and transform only.

Adapted from unslop by Damir Sokolovsky (https://github.com/heydamir/unslop, commit 8091f22, CC BY 4.0); changes are listed in LICENSES/NOTICE.md.
