# Huck

**Pacific Huck** is a retro arcade game about West Coast high school ultimate.

Play it at https://zealacy.github.io/Huck/ or open `index.html` in a browser. The whole game is one file, `src/pacific-huck.html` (also published as a claude.ai artifact). `sh build.sh` wraps it into `index.html` with the page head, including the tags that let phones install it; run it after every change to the game. `manifest.webmanifest`, `icons/` and `sw.js` are what make it installable and playable offline.

## Playing
Pick two of 17 real high school programs from Washington, Oregon and California and play to 7, or run your own program in head coach mode (below). The schools wear their real colors; every player is made up.

- You control whoever has the disc. Aim with the mouse and click for a flat throw, or shift-click to huck; on a phone, put your thumb where it should go and lift. Throwers can't run, so every point is a chain of passes into the end zone.
- The dot over each teammate shows how open he is right now: green, yellow or red. Catches come down to position. Get the receiver between the disc and his man and it's his.
- The red wedge is the mark. Fake with Space, bend the throw around it with Q and E, or go to the open side. At stall 6 a handler comes back for the dump and a cutter breaks deep. Press D (DEEP on a touch screen) to send one deep yourself.
- Your cutters run themselves in one of four sets: Vertical, Horizontal, 4-1 or 1-4. Against a zone they switch to zone offense on their own.
- Their defense plays person most of the time and a 3-3-1 zone more often in wind and rain. A tipped disc stays live until it hits the ground.
- Lose the disc and your D-line plays their possession out while a coach makes the calls and a play-by-play tells you how it went. Turn on Advanced defense to watch at 1.25× and make the calls yourself.
- Before every point you call a line of seven from a 14-player roster, or let the coach call it. Players tire as they play and recover on the sideline. Each team has two timeouts.
- Players lay out when they have to, and sometimes when they won't get there. At the sideline they wait on the line instead of running out; at the goal line they toe it.
- Score a close one and the scorer dances. Each school's field has its own view (golden hills, the bay, a volcano, a skyline or the Sound), and every game gets its own time of day and weather, from golden hour to a downpour or snow.

## Head coach
The main mode: run one program for as many seasons as you like.

- Players earn skill points by playing, and you choose which ratings to spend them on. Each rating has its own ceiling, and once a player reaches all of them he's done developing.
- Wins earn coaching credits (CC). Spend them on facilities (training, conditioning, recruiting and a middle school program), on repairs as those wear down, on extra roster spots up to 25, or on skill points for a player: 3 CC for the first each season, then one more for each after.
- The Stadium screen spends CC on your home field, all for looks: bigger stands, a scoreboard, a food truck, sideline ads, flags, tents, a drink station and a bench with your subs on it.
- Every offseason the seniors graduate and you fill varsity for free from your JV and a new freshman class. Recruiting decides how many freshmen come out and the middle school program how good they are. Freshmen you pass on play JV and develop on their own.
- During the season you can swap players between JV and varsity at the same position, rename players, and set the O- and D-lines that every line call starts from.
- Players keep career stats and honors, and the best careers go into the program's Hall of Fame.
- A player who maxes out at 9.0 or better unlocks a legendary celly of his own. Which one stays a surprise until he does.

Career mode (one player for four years) is archived in `archive/career-mode/`, with notes on how to add it back.

## Settings
Each save keeps its own difficulty, line calls, offense style, catch ring and Advanced defense. Quick games set theirs on the pre-game screen.

- Difficulty: Easy, Normal, Hard, Doom, Edward's Despair, or Dynamic, which shifts after every point so you win a few more than you lose. It locks during a game.
- Catch ring (off by default): time contested catches yourself. Play slows and a ring closes on the receiver; press Space, click or tap as it closes.
- Advanced defense (off by default): watch your D-line at 1.25× and make its calls from the row along the bottom: Person or Zone, the force, the sideline trap, poach and pressure. Each point starts from the coach's calls. Pressure, the trap and the poach beat a shaky thrower (THR on his card); a big arm gets around them. There are no timeouts while they have the disc. It's also in the pause menu, from the next defense point.

## Controls (laptop)
| Input | Action |
| --- | --- |
| Mouse | Aim |
| Click | Flat throw |
| Shift+click (or right-click) | Huck |
| Q / E | Curve the next throw; it still lands where you aim, but anyone on the bow can reach it |
| Space | Pivot fake, which opens the mark briefly |
| D | Send a cutter deep |
| T | Timeout (two per game, on offense) |
| Esc / P | Pause |
| M | Mute |
| Enter | Menu shortcuts |
| 1 / 2, F, R, [ / ], - / = | Advanced defense: Person or Zone, cycle the force, the trap, less or more poach, less or more pressure |

## Controls (phone and tablet)
The game notices a touch screen on its own: a phone or tablet starts with touch controls, and a touchscreen laptop switches over when you touch the screen (and back when you use the mouse). On a phone it plays sideways only.

| Input | Action |
| --- | --- |
| Touch the field | Aim where your thumb is |
| Slide, then lift | Fine-tune, then throw. Anything past flat range goes as a huck |
| Quick tap on a teammate | Hit him in stride |
| Lift on the thrower | Cancel |
| HUCK (left thumb) | Make the next throw a huck |
| < and > (left thumb) | Curve the next throw left or right, like Q / E |
| FAKE (left thumb) | Pivot fake |
| DEEP (left thumb) | Send a cutter deep |
| TIMEOUT (top right) | Timeout (two per game, on offense) |
| The defense row (bottom) | Advanced defense: tap ZONE/PERSON, FORCE and TRAP, and − / + for poach and pressure |
| II (top left) | Pause and sound |

## On your Home Screen (free, no app store)
Pacific Huck can sit on a phone's Home Screen like an app: full screen, and it opens with no signal once you've played it.
- **iPhone or iPad:** in Safari, tap Share, then **Add to Home Screen**.
- **Android:** in Chrome, open the ⋮ menu, then **Install app** or **Add to Home screen**.

On phones the title screen has an **Add to Home Screen** button with these steps (on Android Chrome it opens the install prompt itself).

## Save codes
Your head coach program lives only in the browser you play in. A **save code** (title screen, or **Save code** in the hub) is a copy of it as text: keep one as a backup, or load it on another device. On an iPhone, Safari can clear it if you stay away a while, and the Home Screen app keeps its own saves.
