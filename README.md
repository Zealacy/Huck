# Huck

**Pacific Huck** is a retro arcade game about West Coast high school ultimate frisbee.

Play it at https://zealacy.github.io/Huck/ or open `index.html` in a browser. The whole game is one file, `src/pacific-huck.html` (also published as a claude.ai artifact). `sh build.sh` wraps it into `index.html` with the page head, including the tags that let phones install it; run it after every change to the game. `manifest.webmanifest`, `icons/` and `sw.js` are what make it installable and playable offline.

## Modes
- **Quick game:** pick any two of 17 real high school programs from Washington, Oregon and California and play to 7.
- **Rosters and subs:** every team carries 14 players. Before each point you call a line of seven (O-line, D-line, freshest legs or your own picks), or let the coach do it. Players tire the more points they play and recover on the sideline. Subs only happen between points, except for injury subs after layouts and sky battles. Each team gets two timeouts.
- **Offense styles:** pick how your team lines up on O-line points: **Vertical** (2 handlers, 5-man stack; the default; cuts come from the back of the stack, where there's the most room, and each cutter rejoins at the front), **Horizontal** (3 handlers across the back, 4 cutters across the field, handlers swinging it side to side), **4-1** (4 cutters on the disc side cut in turn, 1 alone on the far side goes deep) or **1-4** (1 alone on the disc side works under, 4 on the far side go deep). Head coach mode sets it in the hub; quick games set it on the pre-game screen. Cuts are automatic and there is always one on: the next cutter jabs as the one ahead finishes, never more than two in the lane, about 75% to the live side, and the order and timing change every point. Every cut is a real one: a hard jab the other way, then at least 10 yards coming under or 16 going deep. After a cut, each player returns to his own spot (in Vertical, the front of the stack, so the next man is at the back). Lines with too few handlers fill in with their best throwers.
- **Background offense:** there's always someone cutting on the live side (the side the mark gives you), with break-side cuts and second cutters around it. When you throw, both teams start setting up for where it'll be caught, and a continuation cut is timed to break just as it's caught; cuts that still make sense for the new thrower keep going. After a short swing or dump the thrower sometimes takes off for the give-and-go. Against a zone, your team switches to zone offense automatically: three handlers spread for the swing, two poppers working the holes behind the cup and two wings stretching the wall. Poppers keep to their own side of the disc, slide to the windows with a clear lane from the thrower and pop up into them; wings stay wide and cut up the line, into the seam behind the wall or deep only when they have an open lane. The zone guards areas, so overloading one leaves someone open.
- **Throwing:** aim with the mouse and click (on a phone or tablet: put your thumb where it should go and lift). Flat throws have a little arc that grows with distance, so a long one sails over a defender in the middle of its path; only someone near the thrower or where it comes down can get a hand on it. The preview shows the flight, where it lands, and a circle for how accurate this thrower is: low throwing ratings spray it, high ones put it on a dime.
- **Their defense:** mostly person D. Defenders set up on the force side of their man (fronting him when he's close to the disc, dropping deeper when he's far out), poach the lane a little when their man is far away, and read cuts a beat late. Fast cutters can juke weak defenders, who take a few steps the wrong way; elite defenders rarely bite and stay locked on. When a cutter breaks free, a nearby teammate whose man is standing still switches onto him ("SWITCH!"). In wind and rain they're more likely to play a 3-3-1 zone: a cup of three around the thrower (only the marker within ten feet), a wall of three middles playing the lanes in front of whoever is in their area, and a deep behind everyone. The banner and the stall box tell you when it's a zone.
- **Position decides catches:** if the receiver is between the disc and their defender, it's a catch; if the defender is between the disc and the receiver, it's usually a D; on hucks, whoever is under it wins. Good hands or good defense can still steal one from a bad spot. Defenders front their man, and the ring under each receiver predicts the race if you threw it now: green, yellow or red.
- **Lines and layouts:** receivers don't go out of bounds after a disc. If it's sailing over the sideline they wait on the line in case it curves back in. At the goal line they toe the line for the goal: a toe catch scores, but it's a little harder to hold onto. Players only lay out when they can't get there on their feet, and a dive at a disc just out of reach comes up short.
- **Celebrations:** score in a close game (within three points once the goal is on the board) and the scorer sets the disc down and dances: the disco point, the robot, the running man, the sprinkler, star jumps, spinning the disc on one finger, a shimmy or air guitar. Never the same one twice in a row.
- **Star ratings:** most players are 1–3 stars, good programs have a few 4-star players, and 5-star players are rare (about two in the whole league).
- **Head coach (main mode):** run a whole program, Retro Bowl style, for as many seasons as you like. Every player earns his own skill points by playing (points played, goals, assists, blocks, catches, wins) plus a little from practice, and you decide how to spend each player's points on his ratings. Every rating has its own ceiling (a handler's throws can usually go further than his defense, a defender's the other way around), shown on the player screen as outlined bars; a player's star ceiling is the average. Once every rating is at its ceiling, his skill points become coaching credits instead, one for one: any he earns from then on, and any he was still holding. Wins also earn coaching credits (CC) for facilities (training center, conditioning, recruiting network). You set the O-line and D-line that every line call starts from. You can rename any of your players from his player screen. Every player keeps lifetime stats (games, points played, goals, assists, blocks, completions, turnovers, titles and honors like Team MVP and Defensive Player of the Year). When seniors graduate, the best careers go into the program's Hall of Fame, which also lists the all-time leaders.
- **Varsity, JV and freshmen:** varsity is always 14 players: five handlers, six cutters and three defenders. Every offseason, once your seniors graduate, you fill the open spots for free, either by promoting JV players or by taking freshmen from the new class (the recruiting network sets how many come out, their odds of a high ceiling, and whether you see their exact ceilings). "Fill the rest" picks the best-looking candidates for whatever is still open. Freshmen you don't take play JV. You don't run the JV: its players practice and play on their own and develop through the season and every offseason, a little slower than on varsity (about three quarters of the pace), and once a player is in your program you know his exact ceiling. Each JV player shows his growth, so a sophomore who came on can be promoted next offseason. JV seniors who never make varsity graduate, and the JV keeps at most 20 players. Saves from before the JV get a starting JV, and a roster over the position limits sends its lowest-rated extras to JV at the next offseason. During the season you can also swap players between JV and varsity at the same position: call a JV player up from the JV screen, or send a varsity player down from his player screen, and choose who goes the other way.
- **Career mode** (playing as one player for four years) is archived in `archive/career-mode/`, with notes on how to add it back.

The schools are real and wear their actual school colors. Every player is generated and fictional, with names drawn from about 18,000 first/last combinations suited to the open division.

## Settings
Settings belong to each save. In head coach mode, the **Settings** button on your program's main screen (the hub) holds that program's difficulty, coach-called lines and offense. They're stored in its save and its save code, so two programs can play at different difficulties, and a new program starts at Normal. Quick games pick their difficulty on the pre-game screen, and it's remembered for the next quick game. Saves from before this change keep the settings they were already using.
- **Difficulty:** Easy, Normal (the game as it was built), Hard, or Dynamic. Dynamic starts at Normal and moves after every point, up when you win it and a bit further down when you lose it, so it settles where you win a few more points than you lose; it remembers where you left off from game to game (each program has its own level, and quick games have theirs), and the Settings screen shows where it is. Difficulty changes how well the other team plays (their on-field ratings, which the open dots read too, so they stay honest), how often their drives score, how often the mark gets a hand on your throws, and how true your throws and your receivers' hands are. It's locked in when a game starts and can't change until the game is over; the pre-game screen and the pause menu show the one you're playing.
- **Sound** on or off. This one belongs to the device, not the save (also the M key and the pause menu).
- **Coach calls lines:** the coach picks your seven before every point (also in the pause menu).
- **Offense style** for your program (quick games pick theirs on the pre-game screen).

## Controls (laptop)
| Input | Action |
| --- | --- |
| Mouse | Aim |
| Click | Flat throw |
| Shift+click (or right-click) | Huck |
| Q / E | Curve the next throw left or right (press again for straight; resets after each throw). The disc really flies the curve and still lands where you aim: bend it around the mark (a point-block is much less likely) or around a defender in the lane, but anyone standing on the bow can get a hand on it, and the throw is a bit slower and less accurate |
| Space | Pivot fake, which opens the mark briefly |
| T | Timeout (two per game) |
| Esc / P | Pause |
| M | Mute |
| Enter, 1, 2 | Menu shortcuts and defense calls |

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
| TIMEOUT (top right) | Timeout (two per game) |
| II (top left) | Pause; sound on or off is in the pause menu |

The camera keeps the thrower a little farther from the left edge on touch screens so the buttons don't cover his dump.

On a phone the menus get their own layout: bigger text, every button at least 44 pixels tall, panels that fill the screen and scroll, and the main button (Line up, Take the field, Save lines, Finish recruiting...) pinned to the bottom so it's always in reach. Wide tables drop their least useful columns (the roster keeps name, position, OVR, stars, line and skill points), the coach hub shows the next game first, and picking a player or buying an upgrade keeps your place in the list. Tablets keep the laptop layout but get the same 44-pixel buttons and the pinned main button. On any touch screen the player screen also spells out what each rating does, since there's no mouse to hover.

## On your Home Screen (free, no app store)
Pacific Huck can sit on a phone's Home Screen like an app: its own icon, full screen and sideways, and it still opens with no signal once you've played it (a small offline helper keeps the last copy; updates still arrive as soon as you're online). Nothing to pay and no store involved:
- **iPhone or iPad:** in Safari, tap Share, then **Add to Home Screen**.
- **Android:** in Chrome, open the ⋮ menu, then **Install app** or **Add to Home screen**.

On phones the title screen has an **Add to Home Screen** button with these steps (on Android Chrome it opens the install prompt itself).

## Save codes
Your head coach program is saved in the browser you play in. **Save codes** (on the title screen, or **Save code** in the hub) turn it into a short block of text you can copy or share, and load on any other phone, computer or browser. Use one to back up a long career, or to move it: on an iPhone the Home Screen version keeps its own saves, apart from Safari, and Safari can clear a site's saved data if you don't open it for a while. Loading a code asks before it replaces a program, and a damaged or tampered code is refused or cleaned up.
