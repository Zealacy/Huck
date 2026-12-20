# AI slop audit: Pacific Huck, 2026-12-20

Second pass, eleven days after [the first audit](ai-slop-audit-2026-12-09.md). This one adds a check the first didn't make, for options that come with an explanation they don't need. This file can go in `.gitignore` if you don't want it shipped.

## Research (this run)

Searched December 20, 2026. Most design blogs don't resolve from this session's network (Hacker Noon, Inc., Built In, Venngage, UX Collective, Gigazine, HEY World, jsDelivr), so the design rows rest on search summaries. Wikipedia's "Signs of AI writing" was read directly (revision 1392426140, "as of December 2026").

| Tell | How it shows up | How to check it here | Weight | Source |
|---|---|---|---|---|
| Options that all come with a description, often one that restates the label | Settings, menus, tooltips | Read every screen's labels and the text under them together | Strong. This comes from the user's own feedback, and is always checked | This skill's standing list; Hacker Noon (2026) on AI agents filling game UI with prose "fine for the agent, overwhelming for a human"; itch.io reviews calling text-heavy UI "chatgptslop" and asking for "fewer words, more icons" |
| Indigo or purple gradients, Inter or Geist, three rounded cards in a row, a hero section that could belong to any product | Landing pages | Screenshots; grep CSS | Strong | 925studios "AI slop fonts and gradients" (2026); a Hacker News thread on a tool that flags these (2026); Venngage on the same elements showing up across unrelated designs |
| Weightless copy ("Build faster. Ship smarter."), clichés any product could use | Headlines, taglines | Read the copy | Strong | Inc. (Joe Procopio, 2026); Built In "AI makes bad design look good enough" (2026) |
| Markdown leaking into places that aren't Markdown, emoji before headings, bold-label bullets | README, docs, UI text | Read | Medium. Wikipedia calls Markdown the most common sign of new AI text as of December 2026 | Wikipedia "Signs of AI writing" |
| Corrective "Y rather than X" and "not X, but Y" framings | Copy, docs | grep `rather than`, `not just`, `not only` | Medium. Wikipedia says the "rather than" form is new, "very rare" before about July 2026 | Wikipedia |
| Vague association ("associated with", "in connection with") | Copy | grep | Medium. Among the most common new signs as of December 2026 | Wikipedia |
| AI vocabulary clusters (delve, pivotal, underscore, showcasing, crucial, fostering, vibrant, testament) | Copy, README | grep | Medium when several appear together, weak alone | Wikipedia; Tübingen and Northwestern study via Decrypt (2026); Grammarly (2026) |
| Placeholder text left in ("[Your Name]", "INSERT_…", "PASTE_…_HERE") | UI strings, README | grep | Strong when found | Wikipedia |
| Em dashes everywhere | Copy | Count `—` | Weak now: models were tuned away from them in September 2026 | Wikipedia |
| Code that's locally tidy but doesn't fit the rest; comments that narrate the obvious | Code | Read | Weak, and fading as models stop over-commenting | dev.to "AI code doesn't look like AI code anymore" (2026); DZone; qaskills.sh (2026) |
| Art that melts, mixes styles, or clashes with what's around it | Sprites, icons, signs | Look at the art | Strong | Kotaku, PC Gamer, Wccftech, Insider Gaming on 2026 games (Crimson Desert, Anno 117, 1666: Amsterdam, a GOG sale banner) |

Sources: [Wikipedia: Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing) · [925studios](https://www.925studios.co/blog/ai-slop-design-tells) · [Hacker News](https://news.ycombinator.com/item?id=49290499) · [Inc.](https://www.inc.com/joe-procopio/everyone-sees-the-ai-slop-on-your-website/91439980) · [Built In](https://builtin.com/articles/ai-design-slop-era) · [Venngage](https://venngage.com/blog/ai-slop-in-design/) · [Hacker Noon](https://hackernoon.com/why-ai-agents-keep-designing-interfaces-for-themselves-instead-of-humans) · [itch.io review](https://itch.io/post/13818128) · [incrementaldb review](https://www.incrementaldb.com/community/review/9425) · [Decrypt](https://decrypt.co/348923/5-biggest-tells-something-written-ai) · [dev.to](https://dev.to/yuvrajangadsingh/i-scanned-a-1k-star-cursor-project-ai-code-doesnt-look-like-ai-code-anymore-1lck) · [PC Gamer](https://www.pcgamer.com/software/ai/once-again-players-are-right-to-suspect-ai-was-used-in-a-game-once-again-a-dev-apologizes-for-using-ai-in-their-game/) · [Kotaku](https://kotaku.com/crimson-desert-painting-gen-ai-art-2000680661)

## Findings

### Still fine (checked again)
- **Look:** the pixel-art identity is the game's own: its palette, pixel type, school colors and the field views. There's no purple gradient, no Inter, no glass and no card grid. Every screen was captured at laptop (1280×760) and phone (844×390) sizes with no page errors.
- **Words:** none of the AI vocabulary, no em dashes, no Markdown in UI strings, no placeholders. "Rather than" shows up only in two code comments.
- **Code:** no `console.log`, TODOs or debug leftovers.
- **Art:** all drawn in code at one pixel scale.

### Problems
| # | Where | What | Severity |
|---|---|---|---|
| 1 | Settings (head coach) | Every option has a paragraph under it. Coach calls lines, the catch ring (four sentences), Advanced defense (four sentences) and Sound ("For this computer, in every game. The M key turns it on or off too. It's also in the pause menu.") each get one. There's also a preamble about where settings are saved, plus a "Locked in when a game starts" line that shows even when nothing is locked. The quick-game screen describes the same options in one line each ("Time contested catches yourself."), so the two screens don't match. On a laptop the fourth option is already below the fold; on a phone, everything after Difficulty is. | Obvious |
| 2 | How to Play | 1,135 words. Each key gets a paragraph: Q/E four sentences, D three, MOUSE one long one. The bullets read like a design document: zone offense spells out poppers and wings, their defense describes cushions and reading cuts "a beat late", and one bullet repeats the Settings screen. | Obvious |
| 3 | JV screen | Opens with a five-clause paragraph explaining what JV is, before the table. | Subtle |
| 4 | Facilities | "Level 1 doesn't wear down." is printed on four cards. Each card's now and next lines repeat the same tail: "(they land less often on JV)", "Ceilings show as a range until level 3." The roster card adds three more sentences. | Subtle (repetition looks generated) |
| 5 | Hall of Fame | The full legacy formula (eight weights and two thresholds). Then "Nobody yet." five times, one with a pep line ("Develop a star, win some titles, and see who makes it…"). | Subtle |
| 6 | Lines editor | Under the counts: three sentences on how line calls use these lines. | Subtle |
| 7 | Save codes | A four-sentence paragraph. The iPhone warning (Safari can clear site data) is a real risk and should stay, shorter. | Subtle; keep the warning |
| 8 | Head coach hub | "Players earn skill points by playing, or buy them with CC. Click one to spend his." | Subtle |
| 9 | Pause menu | "Difficulty: Normal. It's locked until this game is over." | Subtle |
| 10 | Offense style (read-only, in a coach game's pregame) | Adds "Used on O-line points (against a zone, your team runs zone offense). Change it from the hub." The style buttons' tooltips repeat the note line beside them. | Subtle |
| 11 | README, Settings section | The Advanced defense bullet runs to exact mechanics (five steps, which calls take hold when, what each does to which arm). It doesn't match the short bullets around it. The README is back up to 1,715 words from 1,400. | Subtle |
| 12 | Team picker | "Real schools in their school colors. Every player is fictional and generated." | Intentional? Keep: it's the line that makes using real school names OK |

## Plan
Direction chosen: one short line only where a player would be unsure or a choice has a real cost (difficulty, catch ring, Advanced defense, facility upgrades, the iPhone save warning). Repeats removed everywhere; README trimmed to match. Shipped as Version 49.4.

## What changed (findings 1–11 fixed, 12 kept on purpose)
Word counts are the visible text on each screen, laptop layout, before → after.

| Screen | Before | After | Change |
| --- | --- | --- | --- |
| How to Play | 1,135 | 417 | A few words per key; 11 short bullets. The bullet that restated Settings is gone. |
| Settings | 227 | 50 | No preamble. Difficulty shows "Locked until this game is over." only while it is. Catch ring and Advanced defense share the quick-game screen's one-liners (one constant now); Coach calls lines and Sound have none. Offense picker no longer repeats its own label. |
| Facilities | 260 | 167 | One intro line on wear. "Level 1 doesn't wear down." removed from every card. Card text shortened; the roster spot note is one sentence. |
| Hall of Fame | 101 | 34 | One line on what counts. "Nobody yet." once; the leader boards appear when there are stats to show. |
| JV | 213 | 170 | One sentence, plus a call-up line in season (fill an open spot, or swap at his position). |
| Lines editor | 208 | 176 | "Every line call starts from these." |
| Save codes | 94 | 46 | Two sentences. The iPhone warning shows on iPhones and iPads. |
| Pause | 35 | 28 | "Difficulty: Normal" only. |
| Hub, player card | | | One-line hints; style tooltips removed. |
| README | 1,715 words | 1,330 | Settings bullets cut to match the game; repeated control details and phone layout notes removed. |

Checked: build and syntax check pass; Hall of Fame boards appear once a player has stats; a full roster's CALL UP opens the swap picker, matching the JV line; every screen captured on laptop and phone with no page errors; How to Play, Settings, Facilities, Hall of Fame and JV screenshots reviewed by eye.

## Left as is
- Team picker disclaimer (finding 12): it's there on purpose.
- Timeout, halftime, install and offseason notes: short and needed.
- Facility cards still show the current and next level in the same words; that is the comparison the card is for.
