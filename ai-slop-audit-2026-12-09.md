# AI slop audit: Pacific Huck, 2026-12-09

What looks generic, templated or unchecked in Pacific Huck, and what was done about it. This file can go in `.gitignore` if you don't want it shipped.

## Research (this run)

Searched December 2026; sources below. Two design blogs (developersdigest.tech and 925studios.co) were blocked from this session's network, so their search summaries were used.

| Tell | How it shows up | How to check it here | Weight | Source |
|---|---|---|---|---|
| Purple-to-blue gradients, glow, glassmorphism, permanent dark mode | Hero, buttons and text | Screenshots; grep CSS for `gradient`, `blur`, `backdrop-filter` | Strong | Search summaries of developersdigest.tech (16 patterns) and monstric.com (both 2026) |
| No chosen font, or Inter | Body and UI text | Check `font-family` | Strong (60% of 120 AI landing pages) | Search summary, 2026 study cited across guides |
| Icon-on-top feature cards in a 3 or 4 grid; pill badge over a centred headline | Landing layout | Screenshots | Strong (63% of the pages) | Same |
| Copy any competitor could use ("swap-the-logo test"); invented stats | Taglines, marketing copy | Read the UI copy | Strong | Same |
| Missing empty, error, disabled and loading states; layout breaks on a phone | Every screen | Phone and laptop screenshots | Medium | Same |
| AI vocabulary (delve, tapestry, pivotal, underscore, showcase, leverage, multifaceted, seamless, elevate, unleash) | Copy, README | grep | Medium; clusters matter more than single words | Wikipedia "Signs of AI writing" (revised to late 2026); zavus.ai and oliviacal.com 2026 lists |
| Copula avoidance ("serves as", "boasts"), negative parallelism ("not only… but also", "it's not X, it's Y"), rule of three | Copy | grep and read | Medium | Wikipedia |
| Hedging disclaimers ("should be treated as… rather than", "does not establish"). New in mid-2026 | Docs | grep | Medium | Wikipedia (dated mid-2026) |
| Inline-header bullet lists (every bullet starts with a bold label), overused bold, emoji in headings | README, docs | Read | Medium | Wikipedia, style section |
| Em dashes everywhere. Weaker since September 2026, when models were tuned away from them | Copy | Count `—` | Weak | Wikipedia em dash section |
| Exhaustive line-by-line comments; leftover debug code, TODOs, console.log | Code | grep | Weak (a July 2026 paper found AI and human comment ratios almost equal) | Axonbuild summary of a July 2026 study; Pangram; Greptile |
| Content nobody checked: stale facts, things that contradict the product | Help text, docs | Read against current behaviour | Strong | Recurring theme in the design guides (fake or meaningless data, "nobody checked the work") |
| Game art: anatomy errors, melted detail, mixed styles, palettes and resolutions | Sprites, icons | Look at the art | Strong | PC Gamer, Kotaku, VGC coverage of 2025-26 game controversies |

## Findings

### Already fine (no change)
- **Look:** the pixel-art identity is specific to this game: its own palette (ink, chalk, sunset orange, gold), pixel display type, a field with real school views. A grep finds one gradient: a transparent-to-dark scrim behind the title menu, there to keep the text readable. There's no `backdrop-filter`, `blur` or glow shadow, no Inter, and no card grids. Nothing fails the swap-the-logo test.
- **In-game copy:** concrete and in one voice ("High school ultimate, from Puget Sound to the Bay", "Move the disc. Beat the mark."). It has zero AI-vocabulary hits, zero em dashes and no emoji. The only exclamation marks are arcade callouts (SKYED!, LAYOUT!).
- **Art:** everything is drawn in code at one pixel scale. The icons match the in-game style.
- **Code:** comments explain game rules and tuning, not the obvious. There are no TODOs, no `console.log` and no dead debug code.
- **Phones:** the layouts hold up and there's no sideways scroll.

### Problems
| # | Where | Tell | Severity | Status |
|---|---|---|---|---|
| 1 | How to Play (laptop): the left key column | The key badges (MOUSE, CLICK...) float with big gaps because the grid stretches to the height of the bullet list. It looks broken and unchecked. | Obvious | Fixed: `align-content:start` on `.keys`; checked on laptop and tablet (the touch layout without the phone single column) |
| 2 | How to Play: the stack bullet | Stale. It says the front of the stack cuts under and players "rejoin at the back"; the game now cuts from the back and rejoins at the front, with four offense styles. | Obvious (to anyone who plays) | Fixed: merged with the offense-style bullet and describes the current rotation |
| 3 | How to Play: the stall bullet | Stale. It mentions only the dump at 6, not the deep cutter added in 47.1. | Subtle | Fixed: names the dump and the deep cutter |
| 4 | How to Play: the bullet list | 16 bullets added one feature at a time in no order (offense style comes last, after settings; catch ring sits between cellys and settings). It reads as accretion nobody edited. | Subtle | Fixed: grouped as throwing and catching, offense, defense, roster, head coach, settings; wording kept |
| 8 | README "Position decides catches" | Stale. It said "the ring under each receiver" shows openness; it's a dot over each teammate (the ring is the catch-ring minigame). A code comment said the same. | Subtle | Fixed in both places |
| 5 | README "Modes" | 20+ bullets, each opening with a bold label and running to a paragraph of exact mechanics and percentages. This is the inline-header list pattern, and it's a wall. | Subtle | Fixed (option a): two plain sections, *Playing* and *Head coach*, with one- or two-sentence bullets and no exact percentages or bold labels. Settings and the phone notes were trimmed the same way. Down from about 3,700 words to 1,400 |
| 6 | Repo root `s_*.png` | Six screenshots from the first day of the project (Nov 17), not referenced anywhere. They show an old version on the GitHub front page. | Subtle | Fixed: removed |
| 7 | Page head | No `description` or social preview image, so a shared link shows a bare title. Not a slop tell, but a default left unset. | Subtle | Fixed: `build.sh` adds a description, Open Graph and Twitter card tags, and `icons/preview.png` (1200×630, the title over a night game under the lights) |

## After the fixes
- Every bullet left in How to Play was checked against the code: open dots, timeouts (two), the settings contents, and roster size.
- Screenshots of How to Play on laptop, phone and tablet (iPad landscape): the keys sit next to their text, nothing scrolls sideways, and there are no page errors.
- The full regression suites were run after the changes.

## Needs a human
Nothing left from this audit. All the art is drawn in code at one pixel scale, so there's no raster art to redraw.
