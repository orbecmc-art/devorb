# The nine passes

Read this before step 5. Run the passes in this order, each across the whole screen before the next. Values come from the project's system when it has one, otherwise from `tokens.md`. Throughout, the screen keeps its regions, its sections in their order, and every function and piece of content.

## Contents

- Working from a link
- 1. Spacing
- 2. Colour
- 3. Icons
- 4. Copy
- 5. Type
- 6. Layout
- 7. Details
- 8. Visuals
- 9. Motion
- Checklist

## Working from a link

Only a link or a saved page, no code: save it with `node <skill>/scripts/snapshot.mjs <url-or-file> <out.html> [--dark | --light] [--width N] [--height N]` and work on a copy. The script needs Playwright: when it is installed outside the project, set `DEVORB_PLAYWRIGHT_DIR` to that folder; install it only after the user's explicit yes.

- Add `--dark` or `--light` to match the theme the user sees.
- The script also saves a screenshot of the live page beside the copy (`original.live.png` for `original.html`). Render the saved copy and compare the two before trusting it.
- Backgrounds drawn by script (canvas, WebGL) do not survive the snapshot: describe them in the audit from the live page.

## 1. Spacing

- Every value is a step of the project's spacing scale. With no system, everything sits on a 4px grid: margins, paddings, gaps and fixed heights are multiples of 4, so 28 or 104 are fine even when they are not in the scale. A 2px step is fine for nudges inside small controls, and an odd value that exactly centres something stays. A fluid `clamp()` the project's system declares between two steps is not a sign.
- Same thing, same size. All rows in a list share one height and one gap; all cards in a row share one padding.
- Space shows grouping. Space inside a group is smaller than space between groups, so a list reads as one block and sections read as separate ones.
- Things line up. Icons sit in one column, labels start on one line, numbers align right in one column. Nothing is nudged off the line with a stray translate or odd margin.
- Padding follows density, with the system's values. With none: compact panels and sidebars around 16, cards 20 to 24, page edges 24 to 32.
- Navigation is the densest part of an app: icons in one column, labels on one line, and a section label closer to its own items than to the section above it. With no system, rows are 32 to 36 tall with 2 to 4 between them, and a section label has 24 above and 8 below. Measure the navigation after the pass: it is where spacing breaks most often.
- Replace one-off values that break the rhythm, like `mt-[13px]` or `py-[11px]`, with steps from the scale.

## 2. Colour

- Build from one neutral ramp, tinted toward the world from the direction. Background, raised surfaces, borders and text all come from that ramp.
- Surfaces the project's system sets stay as they are. With no system, the chrome stays quiet: low-chroma neutrals tinted toward the world. The ramp, and light or dark, follow the direction and the theme the screen already has: a light screen stays light unless the direction gives a reason, and graphite is one ramp, not the default. In apps and dashboards the world tints the surfaces only slightly. People look at them for hours, and the content carries the colour, so a background that reads as orange, brown, blue or green has gone too far, and the world shows mostly in the accent, the charts and the moments. Landing pages can tint their surfaces further toward the world.
- Text roles from the system; with none, three: primary, secondary and muted. Not ten slightly different lavenders. Every text role reaches 4.5:1 on its surface, in every case.
- Accent in the chrome: one in an app or panel, used rarely, for the primary action, the selection or the one number that matters. On a persuasion page a complementary pair is allowed, one hue leading per section. A colour the project's system fixes wins: a single fixed colour stays single.
- The moments from the direction are the exception. Inside them colour can be rich (several hues in a chart, a rendered object with real materials, an image with its own light) as long as it stays inside the world and each colour means something.
- If the brand has a real colour, it becomes the accent and leaves the surfaces. Without one, take the accent from the world.
- Accent with text on it reaches 4.5:1. If it does not, darken it or put dark text on it. Accent used as text on a light surface needs the same contrast, so use a darker shade of it there.
- On dark themes the primary button can be an off-white from the ramp with dark text, and the accent can live in a smaller place like the selection or a key figure.
- Semantic colours only carry meaning, like green for a good change and red for an error, toned down to sit inside the palette.
- Remove hue gradients on surfaces, gradient text, coloured glows and coloured shadows, radial colour washes and blobs behind content, and neon borders. A halo behind a real object that the project's system declares with a reason stays.
- Borders are quiet hairlines: the system's border colour, or, with none, the primary text colour of the ramp at 6 to 10% opacity.
- On dark themes depth comes from surface steps and hairlines, not shadows. A window or object floating over an image may keep a soft neutral shadow. On light themes shadows are neutral and soft; where they go and how large they are comes from the system, or with none from `tokens.md`.
- A gradient lives only inside one of the one or two moments. An active row, a tone shift or a raised surface is a flat tone step, never a gradient. Gradient syntax that survives this pass is deliberate and counted: each one belongs to one of the one or two moments, or it is replaced. Hairlines, grid lines and dividers are borders or SVG lines, never gradient backgrounds.

## 3. Icons

- Every emoji used as an icon, or as decoration in a label, becomes a line icon from one set: the set the project already has; with none, a set from the owner's list in `devorb:visual-direction`'s `references/ui-sources.json`. Use the chosen set. If it cannot be installed or fetched now, write the code against it, or on a static page say plainly that the icons are hand-drawn stand-ins and which set they stand for; the report says it still has to be installed. Never hand-build icons silently.
- One size and one stroke everywhere, 16 or 18px with a 1.5 stroke, unless the project's system sets others.
- Icons take the colour of their text role, usually secondary or muted. They never get their own colours.
- The icon box has the same width in every row and the gap to the label is fixed (the system's, or 8 or 10 with none), so labels align.
- Drop icons that add nothing, like an emoji in every card title or before every section label. Categories that need telling apart carry their colour in the chart or its legend; a coloured dot beside a label appears only when it reports a real, measured state.

## 4. Copy

- Headlines say what the product does for whom, in plain words, so they could not fit another product. Use the facts already on the page; invent none.
- No exclamation marks in interface text, and never `!!`.
- No greeting headlines like `Welcome back, Damir! 👋`. The title names the page with words the screen already has, its section or navigation name, for example `Overview`; never a date or fact the page did not show. A user's name that sat in a removed greeting is listed in the report as removed content, for the user to place.
- Short labels: `Search`, not `Search anything...`.
- A change says what it compares to: `+12% vs last month`, `3 fewer vs last month`.
- Headlines, subheads, labels, buttons and captions end without a period. Only paragraphs of several sentences keep their periods.
- No hype words (supercharge, seamless, unlock, magic, revolutionize, game-changing), and no `AI-powered` on everything.
- Claims nobody can check, like `Loved by 10,000+ teams` or `10x faster`, become quiet and specific if the user confirms they are real, and are removed otherwise. Ask, and list them in the report.
- Example data looks like example data: varied values (not 100, 200, 300), plausible units, uneven dates, and names that are clearly examples (`exemplo.com`, "Cliente Exemplo"). Never `[X]` or `123,456`, never a figure a visitor could take as a claim, never the same few placeholder people. Real data already on the screen stays as it is.
- Badges like `PRO`, `New ✨` or `Beta 🚀` go unless the product really needs them, and then they are quiet text.

## 5. Type

- Keep the project's families when they are part of a real brand or its system. Otherwise the direction chooses, never habit: a default nobody chose, like Inter with no reason, is a candidate to change; take the new family from the table "Free pairs by category" in `devorb:design-system`'s `references/typography.md`. One family for the interface, plus at most one partner: a mono for figures and meta, or a display face for large headlines only.
- A few sizes from a scale. Weights come from the project's system; with none, two weights, 400 and 500, with 600 at most for rare emphasis. No gradient text.
- Hierarchy comes from size and colour, not weight.
- Sentence case everywhere. Labels like `NAVIGATION` or `PAID THIS MONTH` with wide tracking become `Navigation` and `Paid this month`.
- Small text never gets negative letter spacing. Readability on small text means bigger, a bit bolder or slightly looser. Tight tracking is for large display text only.
- Numbers use `tabular-nums` and one format across the screen. Unifying never drops a digit or a decimal the data has and never changes a value: `$124,860.40` keeps its cents and `07` keeps its zero, so pad the others to match (`$48,210.00`).
- No italic for emphasis.

## 6. Layout

- Keep the regions and their places, and the sections and their order. Inside a section, alignment and proportions may change when that makes the screen clearer.
- Keep the navigation the screen has. A sidebar stays a sidebar, at a width that fits its labels; a top bar stays a top bar. Its items, their grouping and their order stay.
- Apps and dashboards keep real app proportions. The shell fills the viewport, content is fluid, capped at the system's width or, with none, around 1440 to 1600, and the page is as long as its content. Never shrink an app into a narrow centred column.
- A screen drawn as a small window on a backdrop takes the viewport at desktop proportions. A drawn browser or operating-system frame (title bar, traffic lights, address bar) goes.
- Hero, without changing the sections: show the real product. Use an asymmetric split, text on one side and the product given at least half the width, or text over a large product view below it. Everything stacked and centred is the template default; keep it only for a short hero with no visual. A generated scene behind the hero comes only after the user saw the prompt, the model and the size, and said yes (`visuals.md`).
- In a split, centre the text block vertically against the visual, so neither side leaves a big empty corner. If the visual is much taller, shorten it instead of pushing the text down. Prefer one solid visual to floating cards and devices next to the text.
- With a scene behind the hero, the text block sits in the upper part, between the navigation and the top of the product view, a little above the true middle.
- Long headlines align left. Centred text works for one or two short lines.
- One primary action and at most one secondary next to it. Any other action stays where it is, drawn quieter: a text link or the secondary style.
- Navigation stays quiet: logo, the existing links, one button. Log in is a quiet text link next to it, not a second button.
- Compose the first screen as a whole. The hero fills the viewport height without a dead empty band. If the content is shorter, centre it or let the product view start low and run past the bottom edge, so the page invites a scroll.
- On small screens, recompose instead of stacking the desktop columns into one long pile: the hero aligned left, the primary action at full width, the secondary visual dropped or simplified, a title that still leads. A dense preview gets fewer rows and columns instead of being zoomed down; no text in it goes below 11px. Navigation folds into one menu button only where it did not fit.

## 7. Details

- Nested radius: an inner radius equals the outer radius minus the padding between them, never less than the smallest radius of the system (4 with none). Radii themselves come from the system, or with none from `tokens.md`. Not everything is a pill.
- Counts and meta become quiet muted text instead of glowing pills; mono only where the direction asks for it.
- Keyboard shortcuts become small keycaps. They stay where they were.
- Charts sit on a muted grid with muted labels. No rainbow bars inside one series, no glowing bars, no uppercase day labels. A chart of placeholder noise gets example data that tells something, by the rule of the copy pass.
- Charts have a hierarchy, like text. One main chart is clearly the biggest data thing on the screen, drawn with care. Anything else that shows data is smaller and different in kind, like a ranked list with thin bars or a short table, never a second chart of the same size. This works inside the sections the screen already has.
- One accent per chart. The thing that matters gets the accent; everything else sits in neutral steps of the ramp. Several hues only when the chart must tell series apart, and even then one leads.
- Stat cards are numbers: a label, a big figure and a change with what it compares to. No sparklines, tallies, mini bars or icons added to fill them. A card can hold a real-looking object when it is the very thing its number counts, like a paid receipt next to paid revenue.
- Vary the sizes. Equal cards side by side with the same kind of content read as a template. Give the grid a rhythm, like compact stats in a row above one wide chart.
- Pick the chart type for the data: a trend is a line, a comparison is bars, a share is one stacked bar or a list with bars, a single goal is a progress bar.
- The active state is a small surface step with a hairline highlight, not a gradient with a glow.
- Hover and focus states exist and stay inside the palette, with a visible focus ring for keyboard users.
- The logo is the product name in the main family, plus a simple mark if there is one. No gradient wordmark and no sparkle tile.
- The signature detail from the direction appears where it belongs and nowhere else. A status dot is a signature only when it reports a real, measured state.

## 8. Visuals

Read `visuals.md` and look at `refs.md` before this pass.

- Decorative filler goes: glossy blobs, orbs, nebulas, floating cubes, glowing grids, holographic brains and robots say nothing about the product.
- A landing hero gets a visual that shows something true. First choice: the real product, captured from it, or its main screen built in code with the project's components or careful HTML and example data that reads as example data. Showing what the copy already claims is not inventing a feature.
- Dashboards and app screens almost never need generated images. Their moments come from the product: a chart drawn with care, figures set well, real content like product photos or avatars. A physical thing the product deals with, like a payment card in a finance app, is usually better built in code with real materials.
- Generate images for an app only for empty states, onboarding and marketing moments, or when the user asks.
- A generated scene or object comes only after you show the user the prompt, the model and the size and hear yes. Without a tool or without the yes, build what you can in code, write the prompt into the report, and leave a plain slot of the right size with no text in it.
- The product view carries a moment, not just a plain card: a rendered object inside it, a rich chart, a small object from the world.
- From the references take qualities (composition, light, restraint, how the moment is placed), never their subject or layout.

## 9. Motion

- Remove motion that loops for no reason: `animate-pulse` or `animate-ping` on things that are not live, shimmer on headings, breathing glows, floating elements and parallax.
- Remove `transition-all`, bouncy springs, `hover:scale` on cards and anything that moves more than a few pixels on hover.
- Keep motion that explains something. A hover is a quick colour or surface change, a press is a tiny scale down, a menu fades and rises a few pixels from where it opens, a changed number tweens.
- Name the properties you transition, like `transition-colors` or `transition-[transform,opacity]`, instead of a catch-all. Never animate width, height, top, left or margins: they stutter on weak devices. Other properties follow the system; with none, transition colour, background, border, opacity and transform only.
- The easing and durations of the project's system; with none, the one curve and few durations of `tokens.md`. Short for feedback, a little longer for things that enter.
- At most one entrance on load: a short fade and rise for the main content with a small stagger. Not every card flying in from a different side.

## Checklist

- [ ] The direction is written and every pass follows it
- [ ] The reply carries the audit and the five direction lines, even under a go-ahead
- [ ] Each audited sign was searched for in the changed files, literally, before being reported gone; every gradient left belongs to a moment
- [ ] The same regions, the same sections in the same order, every link, control, notification, shortcut hint and data item still there and working
- [ ] Every spacing value is on the 4px scale or the project's system, and equal things have equal sizes
- [ ] Icons, labels and numbers each sit in one aligned column
- [ ] The system's colours, or with none one tinted neutral ramp and three text roles; all text at 4.5:1; the accent rule of this page kind
- [ ] No hue gradients, gradient text, glows, coloured shadows or colour blobs
- [ ] No emoji left in the interface
- [ ] One icon set at one size and stroke, from the project or the owner's list; hand-drawn stand-ins named as such in the report
- [ ] Type from the project or `devorb:design-system`'s pairs table, weights from the system or 400 to 600, no uppercase tracked labels, no italic, no negative tracking on small text
- [ ] No exclamation marks, no trailing periods on short strings, no greeting headline, no unverified claims
- [ ] Example data reads as example data
- [ ] Numbers in one format with tabular figures, no digit or value changed
- [ ] Nested radii add up; buttons share the control radius
- [ ] Table row states read apart: header, value in use, selection and keyboard focus
- [ ] No drawn browser or OS window; no status dot without a real state behind it
- [ ] A hero shows the real product or a preview with at least one moment, never filler and never a labelled placeholder
- [ ] The first screen is composed as a whole with no dead empty band
- [ ] No looping or bouncy motion, no animated layout properties
- [ ] No new file but image assets and the copies of step 1; no commit unless asked
- [ ] Template check: swap the product name for another product's. If the screen still fits, push the direction harder in the copy, the visual and the signature

Part of unslop by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), CC BY 4.0. Keep this credit in copies and adaptations.

Adapted from unslop by Damir Sokolovsky (https://github.com/heydamir/unslop, commit 8091f22, CC BY 4.0); changes are listed in LICENSES/NOTICE.md.
