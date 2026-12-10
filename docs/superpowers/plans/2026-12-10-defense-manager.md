# Defense Points and Advanced Defense Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Every defense point plays out in the field engine with their team on offense. You either coach it live on the field at 1.5× (Advanced defense) or a coach runs it in the background and the play-by-play reports what really happened.

**Architecture:** Defense points swap sides. A flag, `G.oppBall`, puts their line in `G.off` and yours in `G.def`, mirrored along the field. Everything that assumed "side 'off' is mine" asks `mine(e)` instead. An auto-thrower drives their offense, and a defense settings object, `G.dset`, steers your defenders. Simulated mode steps the same engine headless with an event log and writes the play-by-play from that log. Advanced mode draws the point at 1.5× with a control row.

**Tech Stack:** One HTML file of plain JavaScript and canvas, built by `build.sh`. Tests are Node + Playwright scripts in the scratchpad, driving `index.html` through `window.__huck`.

**Spec:** `docs/superpowers/specs/2026-12-10-defense-manager-design.md`

## Global Constraints

- All game code goes in `src/pacific-huck.html`. No libraries. Build with `sh build.sh`, which writes `index.html`.
- Syntax check after every build: `S=/tmp/claude-0/-home-user-Huck/54ccae13-a664-512a-a9f9-0292a87dc597/scratchpad; sed -n '/<script>/,/<\/script>/p' index.html | sed '1d;$d' > $S/check.js && node --check $S/check.js`.
- Test scripts live in `$S` (the scratchpad above) and run from there (`cd $S && node <file>.js`). They load `file:///home/user/Huck/index.html`. Never commit them, `site/` or screenshots.
- Field: `FL=110`; end zones 0–20 and 90–110; the engine's offense always attacks right. Mirroring: `x_theirs = 110 - x_yours`, with the same `y`.
- The stall count runs at normal pace on every defense point. Neither difficulty nor pressure changes its timing.
- There are no timeouts on defense.
- Advanced points run at 1.5× game time per real second. Offense runs at 1×.
- Fatigue: a defense point adds a flat `G.load+=7`, plus pressure's extra on top. Load from live time doesn't count on defense.
- Balance targets, with the coach's calls: their drives score about 53% on Normal, 64% on Hard, 76% on Doom and 94% on Edward's Despair, with Easy below Normal.
- Advanced mode: the attentive policy scores about 5 points below the coach on Normal, with a smaller edge on harder difficulties. Leaving the middle values alone does a little worse than the coach.
- Line strength: about 7.5 points of their scoring per rating point of `teamOff(theirs) - teamDef(yours)`.
- Play-by-play: 4–9 lines, all from the event log, real names, never the same wording twice in a row, no "undefined", shown at about 650 ms per line.
- Touch controls are at least 44 px and never cover the middle of the field.
- The "Advanced defense" setting is per save and off by default. Old saves load with it off. A change applies from the next defense point.
- Offense plays exactly as before.
- Ship as Version 48 (a whole-number bump).
- Commits end with:
  ```
  Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
  Claude-Session: https://claude.ai/code/session_01P6GkNahnfyXP9KbBDakeKD
  ```
  Push only to `claude/cool-gates-uqgfma`.

## Review Focus

1. **The result is applied twice.** Pressing Enter and clicking "Take it the other way" (or the dead-time callback racing a key) must give exactly one possession or one point. Test: Task 6, Step 1, `once`.
2. **Their point ends the half or the game.** In both modes, the halftime screen or the game-over screen shows the right score, and no defense panel or control row is left behind. Tests: Task 6, Step 1, `halfgame`; Task 7, Step 1, `endrow`.
3. **The pause menu during an advanced point.** Toggling Advanced defense leaves the current point in its mode and applies from the next one. Forfeit leaves no control row, ticker timer or 1.5× speed behind. Test: Task 7, Step 1, `pausemid`.
4. **Turnovers at the field's edges.** A D inside either end zone, or a throw out past the back line, starts your possession at `x` in 20–90 and `y` in 0–40. Test: Task 1, Step 1, `edges`.
5. **Layout-D injuries on defense.** Your sub takes the spot in your colors and with your stats, nothing crashes, and in simulated mode the play-by-play reports the sub. Tests: Task 1, Step 1, `injury`; Task 6, Step 1, `subline`.

---

### Task 1: Side swap, defense possession lifecycle, headless runner

**Files:**
- Modify: `src/pacific-huck.html`, in these functions:
  - `mkEnt` (719), `buildEnts` (776), `maybeInjury` (819)
  - `doCatch` (2126), `goal` (2155), `turnover` (2178), `liveLogic` (2201), `update` (2255)
  - `throwDisc` (1801): refuse non-AI throws when `G.oppBall`
  - the two color sites (`e.side==='off'?G.meCol:G.oppCol`, about 2854 and 3142)
  - `beep`/`SFX`, `fx`, `banner`, `toast`: silent when `G.headless`
  - the `window.__huck` hooks (4207)
- Test: `$S/defside.js` (new)

**Interfaces:**
- Produces:
  - `G.oppBall: boolean`, false except during a defense point.
  - `G.headless: boolean`, true only inside `simDefPoint`.
  - `mine(e) -> boolean`: `e.side===(G.oppBall?'def':'off')`.
  - `entCol(e) -> {j,s}`: used by both color sites.
  - `teamOf(e) -> team`, used by `endZoneHands`, banners and injuries.
  - `buildEnts()`: with `G.oppBall`, `G.off` comes from `G.oppLine` (boosted) and `G.def` from `G.myLine`, your best defender on their best player. The boost goes to their team on either side, so `mkEnt(b,side,idx,meId,boost)` gets the boost passed in.
  - `beginDefPoint(x, fromPull, y) -> void`, where `x` is in your frame as today's `startDefense` argument. It sets `G.oppBall=true`, calls `buildEnts()` and `setupPossession(110-x, fromPull?rand(8,32):y, label)`. `G.dScheme` comes from `G.dset.scheme`; until Task 4, use `'person'`.
  - `G.defRes`: set when their possession ends. Shape: `{scored, kind:'goal'|'d'|'block'|'drop'|'turf'|'out'|'stall', by:player|null, scorer:player|null, assist:player|null, x, y}`. `x`/`y` are where your possession starts, in your frame: `x=clamp(110-x_engine,20,90)`, `y=clamp(y,0.5,39.5)`.
  - `simDefPoint(x, fromPull, y) -> G.defRes`: `beginDefPoint`, then `update(1/60)` with `G.headless=true` until `G.defRes` is set, capped at 240 game seconds. At the cap, end it as a stall by the current mark. Restores `G.headless=false`. Doesn't apply the result.
  - `applyDefResult(res) -> void`:
    - Always: `G.load+=7`.
    - Scored: `G.score[1]++`, `G.nextReceiver=0`, `G.oppBall=false`, `afterPoint()`.
    - Otherwise: credit `G.stats[res.by.id].d++` if `res.by` is on your roster, `G.oppBall=false`, `buildEnts()`, `setupPossession(res.x,res.y,'YOUR DISC')`.
  - `autoThrow(dt)`: the current demo thrower, moved out of `liveLogic` as is. `liveLogic` calls it when `G.demo||G.oppBall`.
  - `turnover` now calls `startDefense(clamp(x,20,90),false,o.y)`.
  - `startDefense(x, fromPull, y)`: until Task 6, keep the old panel.
  - Hooks: `__huck.simDefPoint`, `__huck.applyDefResult`, `__huck.mine`, `__huck.entCol`.
  - Test hooks:
    - `__huck.endDef(o)` runs `turnover`'s defense-point end path with `o={kind,x,y,by}` given in engine coordinates.
    - `__huck.forceInjury=true` makes `maybeInjury` treat its chance as 1.
  - Through Task 5 the game's own screens still use the old defense panel. The new path is reached only through these hooks until Task 6 switches it over.
- Consumes: nothing new.

- [ ] **Step 1: Capture the offense baseline, then write the failing test**

Baseline before touching code: `cp index.html $S/base48.html && cd $S && node diffsim.js 150 > base48_diffsim.txt`. Keep the "you score on N% of possessions" and per-throw lines; Task 8 compares against them.

`$S/defside.js` starts a quick game (lks vs pal), clears the UI and timers as `diffsim.js` does, then checks the cases below. Each prints `PASS name` or `FAIL name detail`, and the script prints `errors N` at the end.

- `swap`: after `beginDefPoint(60,false,20)`:
  - `G.off` players are all from `G.oppLine` and `G.def` from `G.myLine`;
  - `mine(G.def[0])===true`;
  - `entCol(G.def[0])===G.meCol` and `entCol(G.off[0])===G.oppCol`;
  - the holder is at `x≈50`.
- `runs`: 200 × `simDefPoint(rand(25,85), i%2===0, rand(5,35))`:
  - every result has a `kind` in the set above;
  - `scored===(kind==='goal')`;
  - `x` is in 20–90 and `y` is in 0–40;
  - `by` is in `G.myLine` whenever `kind` is `'d'`, `'block'` or `'stall'` and `by` isn't null;
  - fewer than 1% of points hit the cap.
- `apply`: `applyDefResult` on a non-scoring result:
  - `G.oppBall===false`;
  - `G.off[0].p.base` is in `G.myLine`;
  - `G.anchor.x===res.x`;
  - the defender's `G.stats[..].d` went up by 1;
  - `G.load` went up by 7.
- `applygoal`: on a scoring result, `G.score[1]` went up by 1 and nothing else in `G.stats` changed.
- `nostats`: across `runs`, no `G.stats` entry was created for their players, and no page errors.
- `noinput`: during a point, `__huck.throwDisc('flat',x,y,false)` returns false.
- `edges` (Review Focus 4): force results at engine `x` 5, 15, 95, 108 and `y` −2, 42 through a test hook (`__huck.endDef({kind:'d',x:..,y:..})`, which runs the same end path as `turnover`). The applied possession has `x` in 20–90 and `y` in 0–40.
- `injury` (Review Focus 5): set `maybeInjury`'s chance to 1 with a test hook, then run a layout D during a point:
  - the sub is from your roster and is now in `G.myLine`;
  - `entCol` of that entity is `G.meCol`;
  - no errors.
- `offense`: a normal offensive possession still has `mine(G.off[0])===true` and `G.oppBall===false`.

- [ ] **Step 2: Run the test and check that it fails**

Run: `cd /home/user/Huck && sh build.sh && cd $S && node defside.js`
Expected: FAIL (`beginDefPoint`/`simDefPoint` aren't defined).

- [ ] **Step 3: Implement**

- Search for `side==='off'`, `side==='def'`, `G.off`, `G.def`, `G.me.`, `G.stats` and `diffL()`, and decide each one with `mine(e)`/`teamOf(e)`.
- `doCatch` and `goal` must not touch `G.stats` for their players.
- With `G.oppBall`:
  - `goal` builds `G.defRes` (scorer and assist are their players), banners "POINT {their abbr}" with the scorer, and sets `G.after` to the mode's handler. Until Task 6 that handler is `applyDefResult(G.defRes)`; when `G.headless`, the runner reads `G.defRes` instead.
  - `turnover` does the same with the kind, `by` (`o.by` when that entity is yours) and the mirrored spot.
- `goal` with `G.oppBall` must keep every non-random condition of the old `scored` expression in `simDefense` (read line 2336 before writing it). When one of them holds, the catch becomes a drop turnover in the end zone instead of a goal.
- No ring and no open dots or aim preview for their receivers: check `G.ringOn&&!G.oppBall` where the ring is created.
- In `update`, live-time load (`G.load+=dt*.5`) is skipped when `G.oppBall`.
- `setupPossession` doesn't pick a scheme when `G.oppBall`. Keep their call for the point in its own field, separate from your scheme on D, and restore it in `applyDefResult`. Your possession after a D then faces their call for the point, as now.

- [ ] **Step 4: Run the tests and check that they pass**

Run: build, syntax check, then `node defside.js`.
Expected: all PASS, `errors 0`.

- [ ] **Step 5: Run the offense-side suites**

Run (from `$S`): `node coach.js; node swap.js; node v42.js; node quickclick.js`
Expected: the same output as before the change (no new page errors).

- [ ] **Step 6: Commit**

```bash
git add src/pacific-huck.html index.html
git commit -m "Defense points: swap sides and run their offense in the field engine"
```

---

### Task 2: Event log, a real auto-thrower, and the defense harness

**Files:**
- Modify: `src/pacific-huck.html`:
  - `autoThrow` (from Task 1);
  - `logEv` calls in `throwDisc`, `doCatch`, `defPlay`, `tipContact`, `layoutAt`, `turnover`, `goal`, `maybeInjury` and `liveLogic` (the stall count).
- Create: `$S/defsim.js`, the harness, used by every later task.

**Interfaces:**
- Consumes: `simDefPoint` and `G.defRes` from Task 1.
- Produces:
  - `logEv(k, data)`: pushes `{t:G.t, k, ...data}` to `G.evLog` when it exists. Kinds and data:
    - `pickup` `{p, x, y, pull}`
    - `throw` `{p, to, type:'flat'|'huck', gain, swing:bool, dump:bool, brk:bool}`, where `brk` means thrown to the break side of the mark (away from `G.os`)
    - `fake` `{p}`
    - `catch` `{p, from, x, y, gain, layout:bool}`
    - `near` `{p, d}`, a defender within 1.5 yd of the catch
    - `bid` `{p, side}`
    - `tip` `{p}`
    - `stall` `{n, mark}`, at 6 and up
    - `sub` `{out, in, mine}`
    - `coach` `{what, why}` (Task 5)
    - `end` `{res}`
  - `p` and similar fields are player objects (`e.p.base`).
  - `simDefPoint` creates `G.evLog=[]` and returns it as `G.defRes.log`.
  - `autoThrow(dt)` must:
    - throw upfield to an open receiver;
    - swing or dump when nothing is open upfield by stall 4–6;
    - huck when a deep cutter is a step clear or at stall 8+;
    - pump fake (`G.fake`, `G.fakeCd`) sometimes, more against a tight mark (`G.dset.press`, Task 4; read it as 2 until then);
    - make better reads with their thrower's `thr` and with `diffL()`.

    The pick threshold, timing and huck rule are the builder's.
- `$S/defsim.js` CLI: `node defsim.js <diff> <N> [policy] [key=value ...]`.
  - `diff` is easy, normal, hard, doom, despair or dynamic.
  - `policy` is coach, middle or attentive (until Task 5, coach means middle).
  - The `key=value` pairs force a `G.dset` field, or `start=pull|to`, `wind=mph`, `me=<team id>`, `opp=<team id>`.
  - Output, one JSON line: `{diff, policy, n, score:%, medLen, p90Len, capHits, ends:{goal,d,block,drop,turf,out,stall}, throws:{n,huck,swing,dump,brk,fake}, compl:%, errors}`.
  - Starts are mixed: half from a pull, half from turnovers at `x` 30–85.

- [ ] **Step 1: Write the failing harness checks**

`$S/defsim.js` ends with `CHECK` lines in `--check` mode:
- `capHits/n < 0.005`
- `medLen <= 45` and `p90Len <= 90` (game seconds; 45 game seconds is 30 s real at 1.5×)
- `throws.huck/throws.n` is between 0.05 and 0.25
- `(swing+dump)/n >= 0.15`
- `fake > 0` in at least 15% of points
- every `throw` in the log is followed by a `catch`, a turnover `end` or a `tip`
- no `undefined` in any `p.last`

- [ ] **Step 2: Run it and check that it fails**

Run: `node defsim.js normal 300 middle --check`
Expected: FAIL on the throw mix and fakes (the demo thrower never fakes, swings or dumps early).

- [ ] **Step 3: Implement `logEv` and the auto-thrower**

- [ ] **Step 4: Run it and check that it passes**

Run: `node defsim.js normal 300 middle --check`
Expected: all CHECK lines pass and `errors 0`.

- [ ] **Step 5: Commit**

```bash
git add src/pacific-huck.html index.html
git commit -m "Defense points: event log and a thrower that swings, dumps, hucks and fakes"
```

---

### Task 3: Difficulty levers that favor them on defense

**Files:**
- Modify: `src/pacific-huck.html`: `stallSec` (838), `throwErr` (856), the `pb` line in `throwDisc` (1826), the drop `miss` line (1962)
- Test: `$S/deflevers.js` (new)

**Interfaces:**
- Produces:
  - `stallSec()` returns `.85` whenever `G.oppBall`.
  - `throwErr(...)` uses a factor of 1 for their throws when `G.oppBall`.
  - `markBlockK() -> number`: the difficulty factor on the point-block chance. It's `1+.35*diffL()` on offense (unchanged). On defense it falls as `diffL()` rises, for example `1-.1*diffL()`, clamped to at least .55.
  - `dropK() -> number`: the difficulty factor on drops. It's `1+.4*diffL()` on offense (unchanged). On defense it falls the same way, clamped to at least .5.
  - Hooks: `__huck.lev={stallSec,throwErr,markBlockK,dropK}`.

- [ ] **Step 1: Write the failing test**

`$S/deflevers.js`. For each L in −1, 0, 1, 2, 3 (set `G.diff={mode:'x',L}`):
- `offense`: with `G.oppBall=false`:
  - `stallSec()` equals `.85*(1-.05*max(0,L-1))`;
  - `markBlockK()===1+.35*L`;
  - `dropK()===1+.4*L`;
  - `throwErr(5,20,'flat')` equals the old formula's value.
- `defense`: with `G.oppBall=true`:
  - `stallSec()===.85`;
  - `throwErr(5,20,'flat')` equals the L=0 value;
  - `markBlockK()` and `dropK()` don't increase from one L to the next, and fall from L=0 to L=3.

- [ ] **Step 2: Run it and check that it fails**

Run: `node deflevers.js`
Expected: FAIL (`__huck.lev` is undefined).

- [ ] **Step 3: Implement**

- [ ] **Step 4: Run it, then the harness on every difficulty**

Run: `node deflevers.js` (all PASS), then `for d in easy normal hard doom despair; do node defsim.js $d 300 middle; done`.
Expected: score % is ordered easy < normal < hard < doom < despair.

- [ ] **Step 5: Commit**

```bash
git add src/pacific-huck.html index.html
git commit -m "Defense points: difficulty favors them when they have the disc; stall at normal pace"
```

---

### Task 4: Defense controls and their effects on the field

**Files:**
- Modify: `src/pacific-huck.html`:
  - `computeForce` (860)
  - `manSpot` (1062) and `guardSteer` (1051)
  - `markSteer` (1187)
  - `zoneSpot`/`zoneAssign`, for the trap wall
  - `doCatch`: a scheme change takes effect on the next catch
  - the `pb` line, through a pressure factor
  - `applyDefResult`: pressure fatigue
  - `newMatch`: `G.dset` init
- Test: `$S/defctl.js` (new; uses `defsim.js`)

**Interfaces:**
- Consumes: `logEv` kinds from Task 2, `simDefPoint` and `markBlockK` from Tasks 1 and 3.
- Produces:
  - `G.dset = {scheme:'person'|'zone', force:'fh'|'bh'|'mid', trap:boolean, poach:0..4, press:0..4}`. Middle values `{scheme:'person', force:'fh', trap:false, poach:2, press:2}` are set in `newMatch` and carried across the game's defense points.
  - `setD(k, v, why) -> void`: clamps, assigns, and logs `coach` events when `why` is given. Every change goes through it.
  - `forceOS(y) -> -1|1`:
    - `fh` is +1 and `bh` is −1;
    - `mid` is `y<20?1:-1`;
    - with `trap` and `|y-20|>=8`, it's toward that sideline: `y<20?-1:1`.
  - `computeForce` uses `forceOS` when `G.oppBall` and keeps today's rule otherwise.
  - Scheme: a change to `G.dset.scheme` becomes `G.dScheme` at their next catch (`doCatch`). Zone runs `zoneRoles()` and `zoneAssign()`. Their offense switches style to match (`zoneO`/`vert`) at that catch.
  - Poach: `manSpot`'s sag toward the lane runs from none at 0 to heavy at 4. Today's `.2` cap is step 2.
  - Pressure:
    - the mark stands closer: today's 1.2 yd is step 2;
    - the point-block chance gets a factor that rises with `press` (today's is step 2);
    - guards shade harder toward the open side, so the break side opens up;
    - `applyDefResult` adds extra load for steps 3–4 on top of the flat 7.
  - Trap: besides `forceOS`, the defender of the nearest handler on the middle side (in zone, the wall) denies the swing lane while the disc is within 8 yd of a sideline.
  - Hooks: `__huck.dset` (get/set) and `__huck.setD`.
  - Starting magnitudes are the builder's; Step 4 fixes them.

- [ ] **Step 1: Write the failing test**

`$S/defctl.js` has a geometry check and outcome checks.

`geom` (one point, stepped, with positions read):
- the mark's distance at `press` 4 is smaller than at 0;
- with `poach` 4, the mean distance from guards (more than 24 yd from the disc) to their men is larger than at 0;
- `G.os===forceOS(y)` for every force and for the trap near and away from a sideline;
- after `setD('scheme','zone')`, `G.dScheme` changes only at the next catch;
- no defender moves more than `speed*dt*1.5` in one step at the switch.

Outcomes, N=400 points each, on Normal, other controls at middle values:
- `press`: point blocks per throw at 4 > at 0, and completed `brk` throws at 4 > at 0.
- `poach`: `d`/`block` ends from throws into the lanes at 4 > at 0, and completed `dump` throws at 4 > at 0.
- `trap`: stalls plus turnovers within 8 yd of a sideline with the trap on > off.
- `zone`: in wind=15 against weak throwers (opp roster's `thr` lowered by 2), their score % in zone < in person. With strong throwers (+2), it's not lower.

Each comparison must hold with a margin larger than 2 standard errors. Print the numbers.

- [ ] **Step 2: Run it and check that it fails**

Run: `node defctl.js`
Expected: FAIL (`__huck.setD` is undefined).

- [ ] **Step 3: Implement**

- [ ] **Step 4: Run it and tune until it passes**

Run: `node defctl.js`
Expected: all PASS. Then `node defsim.js normal 300 middle --check` still passes, and `node defside.js` still passes.

- [ ] **Step 5: Commit**

```bash
git add src/pacific-huck.html index.html
git commit -m "Defense points: scheme, force, trap, poach and pressure change how your line defends"
```

---

### Task 5: The coach, and balance tuning

**Files:**
- Modify: `src/pacific-huck.html`: new `coachD(when)`, called from `beginDefPoint` (`'start'`) and from `doCatch` when `G.oppBall` (`'catch'`); tuning constants from Tasks 2–4.
- Modify: `$S/defsim.js` (the coach and attentive policies)
- Create: `$S/fullgame.js` (sanity check)

**Interfaces:**
- Consumes: `G.dset`, `setD`, `logEv('coach')`, `simDefPoint`.
- Produces:
  - `coachD(when) -> void`. It calls `setD(k, v, why)` with a short reason, such as `'wind'`, `'weak throwers'`, `'strong throwers'`, `'pinned'`, `'zone beaten'` or `'cutters open'`. It reads:
    - wind and rain: zone odds as `pickScheme` does today;
    - the average `thr` of their line: less poach against strong throwers, more against weak ones;
    - the disc within 8 yd of a sideline: trap on, and off when it's back in the middle;
    - how the point is going: out of zone after a completed swing gains 10+ yd, out of person after two upfield completions of 10+ yd in a row;
    - your line's energy (`G.en`): less pressure below 60.

    It reconsiders on a catch only some of the time (the builder sets how often), so an attentive player can beat it.
  - `G.dPolicy: 'coach'|'manual'`: `coachD` acts only when it's `'coach'`. Simulated points use `'coach'`. Advanced points use `'manual'`, but `coachD('start')` still sets the first point's calls, and the user's settings carry over after that.
  - In `defsim.js`:
    - `coach` sets `G.dPolicy='coach'`;
    - `middle` sets `'manual'` with middle values;
    - `attentive` sets `'manual'` and runs a scripted rule on every catch that makes the best situational call (the same signals as the coach, every catch, plus anything else the harness can read).

- [ ] **Step 1: Write the failing checks**

`defsim.js --balance` runs N=600 per difficulty with the coach policy and checks:
- normal 53 ± 3;
- hard 64 ± 3;
- doom 76 ± 3;
- despair 94 ± 2;
- easy < normal − 5;
- pull starts score more often than turnovers at `x`≥75 (your frame, deep in their end).

`defsim.js --policies` runs normal and despair, N=800 each:
- `attentive` is 3–7 points below `coach` on normal;
- the gap on despair is smaller than on normal;
- `middle` is 0–5 points above `coach` on normal.
- `bad` is at least 3 points above `coach` on normal. `bad` is a fourth harness policy: poach 4 against their line with `thr` +2, the trap kept on, and pressure 4 all point.

`defsim.js --slope` uses 4 line pairings. Line ratings are changed through the test hook: their `G.oppLine` with off ±1, and your `G.myLine` with def ±1. The fitted slope of score % against `teamOff(theirs)-teamDef(yours)` must be 6–9 points per rating point.

- [ ] **Step 2: Run them and check that they fail**

Run: `node defsim.js normal 600 coach --balance`
Expected: FAIL (`coachD` is missing, and the rates are untuned).

- [ ] **Step 3: Implement `coachD` and tune**

Tune in this order:
1. The auto-thrower and the defense levers, for the Normal rate and the difficulty spread.
2. The control magnitudes, for the policy gaps.
3. The defenders' rating effects, for the slope.

Keep `defctl.js` passing while you tune.

- [ ] **Step 4: Run all the checks and the sanity games**

Run: `node defsim.js x 600 coach --balance && node defsim.js x 800 x --policies && node defsim.js normal 600 coach --slope && node defctl.js && node defsim.js normal 300 middle --check`
Expected: every CHECK passes.

Then `node fullgame.js 40 <diff>` for normal, hard and doom. It plays quick games to the end: the offense bot from `diffsim.js` on offense, `simDefPoint`+`applyDefResult` on defense. It reports points per game and the win %. Compare with the same script run on the Version 47.2 build saved in Task 1 (`$S/base48.html`, with `URL=` pointing at it; on that build, defense uses `simDefense`). Write both lines to `$S/fullgame_cmp.txt`. A shift over 10 points in win % needs investigating before moving on.

- [ ] **Step 5: Commit**

```bash
git add src/pacific-huck.html index.html
git commit -m "Defense points: a coach makes the calls; balance tuned to each difficulty"
```

---

### Task 6: The play-by-play and the simulated defense screen

**Files:**
- Modify: `src/pacific-huck.html`:
  - replace `startDefense`, `simDefense`, `runDefense` and `finishDefense` (2302–2400);
  - new `pbpLines`;
  - the `__huck.simDefense` hook is removed.
- Modify: the two scratchpad suites that click `#dchoices` or call `__huck.simDefense`. Find them with `grep -l "dchoices\|simDefense" $S/*.js`; they include `defnames.js`.
- Test: `$S/defpbp.js` (new)

**Interfaces:**
- Consumes: `simDefPoint`, `G.defRes.log`, `applyDefResult` and `setOf(G.career).advD`. Until Task 8 adds the setting, it's read as falsy.
- Produces:
  - `pbpLines(log, res) -> Array<string|{t,c}>`. Rules:
    - 4–9 lines;
    - the first line is the pickup (pull or turnover spot);
    - then the coach's calls and the notable moments, by priority: a huck and how it ended, a gain of 12+ yd, a swing that beats the zone, a near-D, a layout bid, a sub, the stall at 7+, then routine swings only if fewer than 4 lines;
    - the last line is the end, with names and class `'good big'` or `'bad big'`.
    - Wording: several templates per kind, never the same template twice in a row (within the point, and with the previous point's last template). Names come from `pname`/`tag` of the logged players. Coach lines read like "Coach calls the zone. Wind's up."
  - `startDefense(x, fromPull, y)`:
    - when `advD` is on, it's `startAdvDefense` (Task 7);
    - otherwise it shows the panel (eyebrow `Defense · a–b`, heading "Your D-line is on", the pickup line), runs `simDefPoint` immediately, and shows `pbpLines` in `#ticker` at 650 ms (800 ms for the last line);
    - then it shows the footer button ("Receive the pull" / "Take it the other way"). Clicking it, or pressing Enter, calls `applyDefResult(res)` exactly once.
    - There's no "Call the D" choice.

- [ ] **Step 1: Write the failing test**

`$S/defpbp.js`. In the page, 300 × `simDefPoint` + `pbpLines`:
- `len`: every play-by-play has 4–9 lines.
- `names`: every surname in the text belongs to a player named in the log; no `undefined`, `NaN` or `[object`.
- `true`: the last line's kind matches `res.kind`, and a scoring line names `res.scorer`.
- `vary`: no two lines in a row use the same template id. Expose ids through `pbpLines(log,res,{ids:true})`.
- `coachline`: in points with a `coach` event, at least one coach line appears in 90% or more of them.

In the real UI (quick game, `advD` off, force a defense point through the turnover path):
- the panel shows no `.choice` buttons;
- the ticker fills;
- the footer appears;
- after clicking it, the score or possession matches the result.
- `once` (Review Focus 1): press Enter and click the footer button in the same tick. `G.score[1]` rises by at most 1, and `setupPossession` runs at most once (count it with a wrapper).
- `halfgame` (Review Focus 2):
  - Set `G.score=[2,3]` with `G.target=7` and force a scoring result: the halftime screen shows `– 4` and no `#ticker`.
  - Set `G.score=[2,6]`: the game-over screen shows, with no defense panel.
- `subline` (Review Focus 5): force an injury in a simulated point through the Task 1 hook. The play-by-play has a line naming both players.

Phone viewport 844×390: the panel and ticker fit without page scroll, and there are no page errors.

Rewrite the two old suites so they check the same things through the new flow:
- **The names check:** no `undefined` in 300 play-by-plays, plus the UI ticker.
- **The other suite:** its score-holding behavior. It must loop on the new footer button instead of `#dchoices .choice`, and keep its current assertions.

- [ ] **Step 2: Run it and check that it fails**

Run: `node defpbp.js`
Expected: FAIL (`pbpLines` is undefined, and the old panel has choices).

- [ ] **Step 3: Implement**

- [ ] **Step 4: Run the new and rewritten suites**

Run: `node defpbp.js && node defnames.js` and the other rewritten suite.
Expected: all PASS, no errors, and the same verdict lines as before the change.

- [ ] **Step 5: Commit**

```bash
git add src/pacific-huck.html index.html
git commit -m "Simulated defense: the full point runs in the background, told from what happened"
```

---

### Task 7: Advanced defense on the field

**Files:**
- Modify: `src/pacific-huck.html`:
  - new `startAdvDefense(x, fromPull, y)`;
  - `loop` (3156): 1.5× when `G.oppBall&&!G.headless`;
  - the control row (DOM, CSS, key and touch handlers);
  - `drawHUD` (3039): a "DEFENSE" label, their stall count, and the player card and end-zone labels read for their team on offense;
  - hide the throw pad while `G.oppBall`;
  - `togglePause`: the row hides while paused.
- Test: `$S/advdef.js` (new)

**Interfaces:**
- Consumes:
  - `beginDefPoint`, `applyDefResult`, `G.dset`, `setD`, `coachD('start')`;
  - `G.dPolicy='manual'` (Task 5);
  - `G.defRes` and `G.after` from Task 1.
- Produces:
  - `startAdvDefense(x, fromPull, y)`: `beginDefPoint`, the row shown, a banner with the pickup. When their possession ends, the normal dead time plays, then `applyDefResult(G.defRes)` and the row hides.
  - Speed: in `loop`, `update` runs at `dt*1.5`, split into two `update(dt*.75)` calls so each step stays at or under .0375.
  - Control row: `#dctl`, buttons:
    - `[data-d=scheme]` (Person/Zone), `[data-d=force]` (Forehand/Backhand/Middle), `[data-d=trap]`, `[data-d=poach]` (− and +) and `[data-d=press]` (− and +);
    - the 0–4 levels show as five pips;
    - `aria-pressed` on the toggles;
    - pixel type and existing button styles;
    - touch targets at least 44 px; on a phone it compacts to one row along the bottom, clear of the field's middle third.
  - Keys while `G.oppBall` and not paused: `1`/`2` scheme, `F` cycles the force, `R` trap, `[`/`]` poach, `-`/`=` pressure. No `T`; `callTimeout` refuses when `G.oppBall`.
  - Hooks: `__huck.advSpeed` (reads the multiplier in effect).

- [ ] **Step 1: Write the failing test**

`$S/advdef.js`, laptop 1280×760 and phone 844×390 (touch), `advD` set on through `SET.advD=true` before the quick game:
- `field`: forcing a turnover starts an advanced point:
  - `G.oppBall===true`;
  - `#dctl` is visible;
  - the throw pad is hidden;
  - no `.dpanel`.
- `speed`: over 2 s of real time, `G.t` advances 2.6–3.2 s.
- `controls`:
  - clicking or tapping each button changes `G.dset` as labeled;
  - the keys do the same on laptop;
  - poach and press stay in 0–4 when mashed 10 times;
  - the force cycles fh → bh → mid → fh.
- `notimeout`: pressing `T` during the point leaves `G.timeouts` unchanged.
- `endsD`: run until the point ends; on a non-goal, after the dead time:
  - `G.oppBall===false`;
  - `#dctl` is hidden;
  - your holder is at `G.defRes.x`;
  - the speed is back to 1×.
- `endsGoal`: force a their-goal result: `G.score[1]` rises by 1, and the next point starts with you receiving.
- `carry`: the `G.dset` set during point 1 is still in place at the start of point 2. A new game starts from the middle values.
- `pausemid` (Review Focus 3):
  - `Esc` pauses (`G.paused`, row hidden);
  - toggling the pause menu's Advanced defense off and resuming keeps this point advanced, and the next defense point is simulated;
  - Forfeit mid-point leaves no `#dctl` and no running ticker timer, and the speed is back to 1×.
- `endrow` (Review Focus 2): with `G.score=[2,6]` and a forced their-goal, the game-over screen shows with no `#dctl`.
- `layout`: on the phone, no part of `#dctl` overlaps the middle third of the canvas. Save screenshots `advdef_laptop.png` and `advdef_phone.png` and look at them.

- [ ] **Step 2: Run it and check that it fails**

Run: `node advdef.js`
Expected: FAIL (`#dctl` is missing).

- [ ] **Step 3: Implement**

- [ ] **Step 4: Run it, and the phone and touch suites**

Run: `node advdef.js && node phone_full.js && node click.js && node quickclick.js`
Expected: all PASS, no page errors.

- [ ] **Step 5: Commit**

```bash
git add src/pacific-huck.html index.html
git commit -m "Advanced defense: watch your D-line at 1.5x and change its calls live"
```

---

### Task 8: The setting, the text, Version 48, and shipping

**Files:**
- Modify: `src/pacific-huck.html`:
  - `SET` (`advD:false`);
  - `setOf`;
  - the new program default `set:{...,advD:false}` (about 3747);
  - `showSettings` (3705): a row with its description;
  - `quickDiffPicker` (3287): a toggle like `#qring`;
  - `togglePause`: a `#padv` button like `#pring`;
  - the How to Play defense bullet;
  - `VERSION`.
- Modify: `README.md` (the Playing and Settings sections)
- Test: `$S/advset.js` (new), then the whole suite list

**Interfaces:**
- Consumes: `setOf(G.career).advD`, which Task 6's `startDefense` reads.
- Produces:
  - `storeSet(career,'advD',v)` persists it. The save code carries it, since save codes are JSON of `CAR`.
  - Old saves with no `advD` read as off.
  - Copy, in the game's voice:
    - **Setting description:** "Watch your D-line play defense and change its calls live. Off: a coach runs it and you get the play-by-play."
    - **How to Play bullet:** "Lose the disc and your D-line plays it out. A coach makes the calls and you get the play-by-play, or turn on Advanced defense to watch at 1.5× and call the scheme, the force, the trap, poach and pressure yourself."

    Final wording is the builder's, within these meanings.

- [ ] **Step 1: Write the failing test**

`$S/advset.js`:
- `default`: a new head coach program has `CAR.set.advD===false`, and a fresh quick game has `SET.advD===false`.
- `settings`: the Settings screen shows the Advanced defense row. Toggling it sets `CAR.set.advD`, and it survives a reload (click `#contk` after the reload).
- `code`: export a save code and import it into a fresh page: `advD` survives. An old code (made from a 47.2 save with `advD` deleted) loads with it off and no errors.
- `quick`: the pregame toggle flips `SET.advD` and persists in `localStorage`.
- `pause`: the pause menu button flips it for this save, and the label updates.
- `seasonD`: in a head coach game, apply a D result for one of your defenders (`__huck.applyDefResult`), then finish the game with a win. The post-game stats and that player's season stats both show `d>=1`.
- `copy`:
  - How to Play contains "Advanced defense" and no longer contains "Call Person or Zone";
  - no visible text anywhere says "Call the D";
  - the version reads "Version 48".

- [ ] **Step 2: Run it and check that it fails**

Run: `node advset.js`
Expected: FAIL (there's no setting row).

- [ ] **Step 3: Implement the setting and the text; update the README's Playing and Settings sections**

- [ ] **Step 4: Run everything**

Run from `$S`, in the background, writing `suites.log` and then `ALLDONE`:
- the existing suites: ringui v42 perset settingsui quickclick click styleui coach phone_full jvsim swap dancegame curve savecode37 home37 legui buysp;
- the two rewritten suites;
- defside deflevers defctl defpbp advdef advset;
- `defsim.js` with `--check`, `--balance` and `--policies`.

Then `node diffsim.js 150 > new48_diffsim.txt`, and compare the offense lines with `base48_diffsim.txt`: the "you score on" % and the per-throw rates must be within noise (±4 points at N=150). Their-drive numbers may differ.

Expected:
- every suite clean, as in 47.2 (savecode37 prints "errors done"; that's normal);
- every CHECK passes;
- offense within noise.

- [ ] **Step 5: Commit, push and publish**

```bash
git add src/pacific-huck.html index.html README.md
git commit -m "Version 48: real defense points, simulated or coached live"
git push -u origin claude/cool-gates-uqgfma
```

Republish the artifact: Artifact `file_path=/home/user/Huck/src/pacific-huck.html`, `url=https://claude.ai/artifact/VEn39t17og7KUqoMgNNVHR`.
