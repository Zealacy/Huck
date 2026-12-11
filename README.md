# Huck

**Pacific Huck** is a retro arcade game about West Coast high school ultimate.

Play it at https://zealacy.github.io/Huck/ or open `index.html` in a browser. The whole game is one file, `src/pacific-huck.html` (also published as a claude.ai artifact). `sh build.sh` wraps it into `index.html` with the page head, including the tags that let phones install it; run it after every change to the game. `manifest.webmanifest`, `icons/` and `sw.js` are what make it installable and playable offline.

## Playing
Pick two of 17 real high school programs from Washington, Oregon and California and play to 7, or run your own program in head coach mode (below). The schools wear their real colors; every player is made up.

- You control whoever has the disc. Aim with the mouse and click for a flat throw, or shift-click to huck; on a phone, put your thumb where it should go and lift. Throwers can't run, so every point is a chain of passes into the end zone.
- The dot over each teammate shows how open he is right now: green, yellow or red. Catches come down to position. Get the receiver between the disc and his man and it's his.
- The red wedge is the mark. Fake with Space, bend the throw around it with Q and E, or go to the open side. At stall 6 a handler comes back for the dump and a cutter breaks deep in case the dump is covered. Press D (DEEP on a touch screen) to send one deep yourself while you hold the disc.
- Your cutters run themselves in one of four sets: Vertical, Horizontal, 4-1 or 1-4. Against a zone they switch to zone offense on their own.
- Their defense plays person most of the time and a 3-3-1 zone more often in wind and rain. A tipped disc stays live until it hits the ground, so either team can still catch it.
- Lose the disc and your D-line plays their possession out. A coach calls the scheme, the force, the sideline trap, poach and pressure as the point goes, and a play-by-play tells you how it went: who caught what, the hucks, the blocks, the coach's calls and why. Turn on Advanced defense to watch it on the field at 1.25× and make those calls yourself.
- Before every point you call a line of seven from a 14-player roster, or let the coach call it. Players tire as they play and recover on the sideline. Each team has two timeouts.
- Players lay out when they have to, and sometimes when they won't get there. At the sideline they wait on the line instead of running out; at the goal line they toe it.
- Score a close one and the scorer dances. Each school's field has its own view (golden hills, the bay, a volcano, a skyline or the Sound), and every game gets its own time of day and weather, from golden hour to a downpour or snow.

## Head coach
The main mode: run one program for as many seasons as you like.

- Players earn skill points by playing, and you choose which ratings to spend them on. Each rating has its own ceiling, and once a player reaches all of them he's done developing.
- Wins earn coaching credits (CC). Spend them on facilities (training, conditioning, recruiting and a middle school program), on repairs as those wear down, on extra roster spots up to 25, or on skill points for a player: 3 CC for the first each season, then one more for each after.
- Every offseason the seniors graduate and you fill varsity for free from your JV and a new freshman class. Recruiting decides how many freshmen come out and the middle school program how good they are. Freshmen you pass on play JV and develop on their own.
- During the season you can swap players between JV and varsity at the same position, rename players, and set the O- and D-lines that every line call starts from.
- Players keep career stats and honors, and the best careers go into the program's Hall of Fame.
- A player who maxes out at 9.0 or better unlocks a legendary celly of his own. Which one stays a surprise until he does.

Career mode (one player for four years) is archived in `archive/career-mode/`, with notes on how to add it back.

## Settings
Each save keeps its own: difficulty, coach-called lines, offense style, the catch ring and Advanced defense. Quick games set theirs on the pre-game screen. Sound belongs to the device (M mutes).

- Difficulty: Easy, Normal, Hard, Doom, Edward's Despair, or Dynamic, which shifts after every point so you win a few more than you lose. It locks when a game starts.
- Catch ring (off by default): on a contested throw, play slows and a ring closes on the receiver. Press Space, click or tap as it closes. Good timing helps him come down with it, and a miss makes it much harder.
- Advanced defense (off by default): your D-line's points play on the field at 1.25×, and a row along the bottom changes the calls live: Person or Zone, the force (forehand, backhand or middle), the sideline trap, and poach and pressure, each in five steps. The scheme switches on their next catch; the rest take hold at once. Pressure, the trap and the poach pay off most against a shaky thrower (the THR on the card of whoever has it); a big arm gets around them, and a tired line can't hold a tight mark. The zone smothers weak arms in the wind, and big arms carve it up. Each point starts from the coach's calls (your force stays where you left it), and there are no timeouts while they have the disc. Off, a coach makes the calls and you get the play-by-play. It's also in the pause menu, and takes over at the next defense point.

## Controls (laptop)
| Input | Action |
| --- | --- |
| Mouse | Aim |
| Click | Flat throw |
| Shift+click (or right-click) | Huck |
| Q / E | Curve the next throw left or right; it still lands where you aim, but anyone on the bow can get a hand on it |
| Space | Pivot fake, which opens the mark briefly |
| D | Send a cutter deep now: the one best placed to beat his man goes, one at a time |
| T | Timeout (two per game, on offense) |
| Esc / P | Pause |
| M | Mute |
| Enter | Menu shortcuts |
| 1 / 2, F, R, [ / ], - / = | Advanced defense: Person or Zone, cycle the force, the trap, less or more poach, less or more pressure |

## Controls (phone and tablet)
The game notices a touch screen on its own: a phone or tablet starts with touch controls, and a touchscreen laptop switches over when you touch the screen (and back when you use the mouse). On a phone it plays sideways only; held upright it asks you to turn it. The phone picture trims most of the sky so the field and players come out bigger, and the scoreboard sits lower and a bit larger.

| Input | Action |
| --- | --- |
| Touch the field | Aim where your thumb is: the dotted line, accuracy circle and white ring appear, with the throw's readout above your thumb |
| Slide, then lift | Fine-tune, then throw. Anything past flat range goes as a huck |
| Quick tap on a teammate | Snaps to him and hits him in stride, the same throw his open dot was judged on (a huck past 30 yards) |
| Lift on the thrower | Cancel |
| HUCK (left thumb) | The next throw is a huck at any distance (resets after each throw) |
| < and > (left thumb) | Curve the next throw left or right, like Q / E |
| FAKE (left thumb) | Pivot fake |
| DEEP (left thumb) | Send a cutter deep, like D |
| TIMEOUT (top right) | Timeout (two per game, on offense) |
| The defense row (bottom) | Advanced defense: tap ZONE/PERSON, FORCE and TRAP, and − / + for poach and pressure |
| II (top left) | Pause; sound on or off is in the pause menu |

The camera keeps the thrower a little farther from the left edge on touch screens so the buttons don't cover his dump.

On a phone the menus get bigger text and buttons, panels that scroll, and the main button pinned to the bottom. Tablets keep the laptop layout with the bigger buttons.

## On your Home Screen (free, no app store)
Pacific Huck can sit on a phone's Home Screen like an app: its own icon, full screen and sideways, and it still opens with no signal once you've played it (a small offline helper keeps the last copy; updates still arrive as soon as you're online). Nothing to pay and no store involved:
- **iPhone or iPad:** in Safari, tap Share, then **Add to Home Screen**.
- **Android:** in Chrome, open the ⋮ menu, then **Install app** or **Add to Home screen**.

On phones the title screen has an **Add to Home Screen** button with these steps (on Android Chrome it opens the install prompt itself).

## Save codes
Your head coach program is saved in the browser you play in. **Save codes** (on the title screen, or **Save code** in the hub) turn it into a short block of text you can copy or share, and load on any other phone, computer or browser. Use one to back up a long career, or to move it: on an iPhone the Home Screen version keeps its own saves, apart from Safari, and Safari can clear a site's saved data if you don't open it for a while. Loading a code asks before it replaces a program, and a damaged or tampered code is refused or cleaned up.
