# Defense points: a real simulation, and an advanced defense mode

Pacific Huck, December 10, 2026.

## Why

You play offense on the field, but about half of every game is defense, and today a defense point is a text box. You make one Person/Zone call, a single dice roll decides the point before any text is written, and the play-by-play is written afterward to match. Nothing on screen reflects what your defenders can actually do.

This change makes defense points real. Their offense plays out in the same field engine your offense uses, against your D-line. There are two ways to experience it:

- **Advanced defense** (a setting, off by default): you watch the point on the field, a little sped up, and coach it live by changing the scheme, the force, the trap and how hard your defenders poach and press.
- **Simulated defense** (the default): the same full point runs out of sight. A coach makes the calls you would make in advanced mode as the point goes, and the play-by-play reports what actually happened, coach's calls included.

## Goals

- Every defense point is simulated in the field engine, in both modes. The result comes from what happens on the field, not from a separate roll.
- Advanced mode lets you react to their offense as it happens. At 1.5× speed you have time to see a cut, a swing or a stack forming, and to respond.
- With advanced mode off, the play-by-play is true: every line comes from an event in the simulated point, with the real players' names.
- Difficulty keeps meaning what it means now. On each difficulty, their drives score about as often as they do today.
- Your offense plays exactly as before.

## Non-goals

- You don't control a defender. You coach the line.
- No timeouts on defense. In ultimate, only the team with the disc can call one during a point, and the game keeps that rule.
- No matchups (choosing who guards whom). Too much to manage on the fly.
- No new offensive features for their team beyond what's needed to run a believable offense (see the auto-thrower below).

## Anti-goals (would make this a failure even if it works)

- Defense points that drag. A typical advanced defense point should take well under a minute of real time, and a simulated one only as long as its play-by-play.
- Controls that do nothing visible. Each control has to change how your defenders line up or move in a way you can see, and change outcomes in a way the simulator can measure.
- A play-by-play that's generic or wrong: placeholder names, events that didn't happen, the same lines every point.
- Breaking offense, saves, or the difficulty balance.

## Constraints

- One file, `src/pacific-huck.html` (built into `index.html` by `build.sh`). No libraries.
- Must work on laptop (mouse and keyboard), tablet and phone (touch, landscape), like everything else.
- Settings are per save, as now: head coach programs store them in their save and save code; quick games pick theirs on the pre-game screen.
- Existing saves load unchanged (the new setting defaults to off).
- The regression suites in the scratchpad must keep passing.

## Approaches considered

1. **Swap sides on defense points (chosen).** On a defense point, their players take the offense slots in the engine (`G.off`) and yours take the defense slots (`G.def`). A flag on the point (call it `G.oppBall`) tells everything that cares whose team is whose: scoring, stats, colors, difficulty, banners, HUD and controls. Their thrower is driven by an auto-thrower built from the one the title-screen demo already uses. Advanced mode draws it at 1.5×; simulated mode runs the same thing instantly with drawing and sound off. One engine means both modes agree and everything the engine already does (cuts, styles, zone offense, layouts, tips, skies, switches) shows up on defense for free. Cost: the biggest change, and the auto-thrower and the balance need real work.
2. **Rebuild the engine so either team can hold the disc.** Cleanest long-term, but hundreds of places assume your team has the disc. More risk to offense for no visible difference. Rejected.
3. **A separate throw-by-throw dice simulation for simulated mode**, field engine only in advanced. Cheaper and easier to tune, but it isn't the full simulation asked for, and the two modes could tell different stories about the same kind of point. Rejected.

## The design

### Running a defense point (both modes)

- A defense point starts where `startDefense(x, fromPull)` is called today: after you score (they receive your pull) or after you turn it over.
- **Field direction.** The engine's offense always attacks to the right. On a defense point their team attacks to the right on screen. Positions convert between your frame and theirs by mirroring along the field: `x_theirs = 110 - x_yours` (same `y`). Concretely, a turnover where you lost it 30 yards from your goal puts them 30 yards from the end zone they attack; their pull reception starts near their own goal line, as today's `startDefense(rand(80,90), true)` implies.
- **Sides.** At the start of a defense point, build entities with their current line (`G.oppLine`) as offense and your D-line (`G.myLine`) as defense, with `G.oppBall = true`. Everything that currently means "side 'off' is mine" must instead ask whose team the entity is on. Known places: colors (`e.side==='off'?G.meCol:G.oppCol`), stats (`G.stats` only has your players), the difficulty boost (`oppBoost` goes to their team, whichever side it's on), injuries (`maybeInjury`), scoring (`goal`), turnovers (`turnover`), banners, the player card in the HUD, the end-zone labels, the open dots, the aim preview, the catch ring and the touch throw pad. The builder should search for `side==='off'`, `side==='def'`, `G.off`, `G.def`, `G.me`, `G.stats` and `diffL()` and decide each one.
- **The end of their possession.**
  - They score: `G.score[1]++`, the scorer's goal is announced as theirs, and play goes to `afterPoint()` with you receiving (as `finishDefense` does today).
  - You get it back (a block, an interception, a drop, a throwaway, out of bounds, or a stall): credit the defender (`d`) where there is one, then swap back to normal (`G.oppBall = false`, your O entities rebuilt from your same line on the field) and start your possession with `setupPossession` at the mirrored spot, as `finishDefense` does today with `res.dX`.
  - A loose disc (tip) caught by your defender is an interception and works the same way.
- **Their offense.** They line up in one of the existing styles (Vertical mostly; zone offense when you play zone, as the engine already does). Their cutting, clearing and continuation logic is the engine's, unchanged.
- **The auto-thrower.** Start from the demo AI in `liveLogic` (it throws to the most open forward option, or to anyone at stall 8+). It needs to be good enough that their offense looks like a real one:
  - prefers completions upfield, swings and dumps when nothing is on, and takes a huck when a deep cutter has a step or the stall is high;
  - pump fakes occasionally (the engine has `G.fake`), more often against a tight mark;
  - respects the mark: throws into the force side are point-block risks as now.
  - Thrower quality scales with their thrower's `thr` rating and the difficulty.
- **Difficulty.** Today the difficulty makes your offense harder in several places (`diffL()`): the other team's ratings (`oppBoost`), stall speed, your throw accuracy, the mark's point-block chance and your receivers' drops. On a defense point those levers must favor them instead of you: their ratings stay boosted; their throws are not penalized; your mark's block chance and their drop rate drop as difficulty rises. The stall count runs at its normal pace on every defense point. Neither difficulty nor pressure changes its timing.
- **Balance target.** Measure with a headless harness over many simulated defense points per difficulty, from a pull and from typical turnover spots, against typical lines. Their scoring rate should land near today's: about 53% on Normal, 64% on Hard, 76% on Doom and 94% on Edward's Despair, with Easy below Normal, and starting field position mattering as it does now. Dynamic follows its level. Tune the auto-thrower, the difficulty levers on defense and the control effects to get there.
- **Advanced mode versus the coach** (*decided: a modest edge for good coaching*). The targets above are for the built-in coach's calls, and simulated mode runs exactly that coach. In advanced mode:
  - A player who reads the field well can push their scoring about 5 points below the coach on Normal (about 53% down to about 48%). The edge is smaller on harder difficulties, so Edward's Despair stays brutal.
  - Bad calls (a heavy poach against strong throwers, a trap they keep swinging through, max pressure on a tired line) do worse than the coach.
  - No single setting is best everywhere: every control has a cost the offense can exploit.

  The harness measures three policies in advanced mode:
  - the coach's calls (must hit the targets);
  - the middle values left alone (should do a little worse than the coach);
  - a scripted attentive coach that makes the best situational call each time (should land about 5 points better than the coach on Normal and less on higher difficulties).
- **Line strength** (*builder's-call guidance, settled in review*). A stronger D-line should still cut their scoring by about as much as it does today: in the old model one point of rating gap between their offense and your defense moved their scoring by about 7.5 points. Measure the slope with strong and weak lines (quick-game rosters, and head coach programs from a weak first year to a strong later one) and tune defender effects until it's in that range, so developing defenders still pays off.
- **The rest of the game** (*my call, settled in review*). The per-drive scoring rate is the hard target. Three side effects are kept close to today:
  - **Fatigue:** a defense point adds the same flat load it does today (`G.load+=7`), not load by live time, so long drives don't wear lines out faster than before. Pressure's extra fatigue comes on top of this.
  - **Injuries:** your defenders can now get hurt on layout Ds, at the same rate as offensive layouts.
  - **Field position:** where you get the disc back now comes from the field, which is the point.

  As a sanity check (not a hard target), run full games with the existing offense bot from the scratchpad (`diffsim.js`) on each difficulty and compare points and games won with today. Investigate any big shift.
- **Length.** Report the median and 90th-percentile length of a defense point in game seconds. At 1.5×, the median advanced point should take well under a minute. If drives run long, the auto-thrower should be more decisive rather than the speed going up.

### Controls (advanced mode)

Shown along the bottom of the field during a defense point. Settings carry over from one defense point to the next within a game, and start each game from the middle values.

```
┌─ their offense on the field, at 1.5× ────────────────────────┐
│                                                              │
├──────────────────────────────────────────────────────────────┤
│ [PERSON] ZONE   Force: [FOREHAND] BACKHAND MIDDLE            │
│ Poach    ■■□□□   Pressure ■■■□□           [SIDELINE TRAP]    │
└──────────────────────────────────────────────────────────────┘
```

- **Person / Zone.** Switching takes effect on their next catch, so defenders don't teleport. Zone is the existing 3-3-1.
- **Force: Forehand, Backhand or Middle.** Sets the open side (`G.os`) and the mark angle for every new thrower, instead of `computeForce` picking from field position. Middle forces the thrower toward the middle of the field (open side away from the nearer sideline).
- **Sideline trap (a toggle button).** When the disc is near a sideline, the force pins it there (open side toward that sideline), and the wall or nearest defenders take away the swing back to the middle. More stalls and turnovers near the line, but a completed swing leaves the field open. Stays on until turned off. Applies in person and zone.
- **Poach (5 steps).** How far defenders whose men are away from the disc sag off toward the throwing lanes. The engine already has a small poach (`manSpot`, up to 20% toward the lane); the slider runs from none to a heavy poach. More poach: more Ds on throws into the lanes, but the dump and deep shots behind the poachers open up.
- **Pressure (5 steps).** How tight the mark plays and how hard the rest deny. Higher: a closer mark and more point blocks (*decided: pressure never changes the stall count's timing*); but the thrower beats a tight mark with a pivot more often (more completed break throws), and your line tires faster (extra fatigue for your D-line at the end of the point).
- **Keyboard (laptop):** `1` / `2` for Person / Zone, `F` to cycle the force, `R` for the trap, `[` / `]` for poach, `-` / `=` for pressure, `Esc` to pause. The builder can change these if they clash. No `T`: there are no defensive timeouts.
- **Touch:** the same row as buttons, big enough for thumbs (44 px), replacing the throw pad during defense points. On a phone it may wrap or compact. It must not cover the field's middle.
- **Speed:** the simulation runs at 1.5× (game time per real second) during advanced defense points, and normal speed on offense.
- **Pause** works as now.

### Simulated defense (advanced mode off)

- The pre-point "Call the D" choice goes away (*my call; you can still ask for it back*). The screen says your line is on D and shows the play-by-play.
- When the point starts, the whole defense point runs immediately in the background: the same engine, the same auto-thrower, drawing and sound off, stepping `update()` with a fixed small time step until the possession ends (with a safety cap on simulated time). It records an event log as it goes.
- **The coach.** In this mode a coach makes the same calls the controls offer, as the point goes, based on what a human would look at:
  - the wind and the rain (zone more likely as it rises, as `pickScheme` does today);
  - their throwers' ratings (more poach against weak throwers, less against strong ones);
  - where the disc is (trap when they're pinned near a sideline);
  - how the point is going (switch out of zone after it's been swung through, or out of person after their cutters keep getting open);
  - your line's energy (ease off pressure as it drops).

  Each change the coach makes goes in the event log.
- **The play-by-play** is written from the event log, not from templates picked at random. It should read like someone narrating the point:
  - who picks it up, and where;
  - the coach's calls ("Coach calls the zone. Wind's up.");
  - notable moments: a big gain ("Nakashima hits Ward up the line for 15"), a swing that beats the zone, a huck and how it ended, a near-D, a layout bid;
  - the stall count when it gets high;
  - how it ended, with names: "BLOCKED! Coleman lays out for the D.", "Drop. Your mark on Vargas made him rush it.", "Stall ten, Coleman on the mark.", "Abbott in the end zone. Point Palo Alto."

  It should pick about 4 to 9 lines from the log, skip routine swings when there are better moments to report, and never repeat the same wording twice in a row. It's shown line by line in the existing ticker at about the current pace, so a simulated point takes a few seconds.
- The canvas behind the panel can stay as it is now.

### The setting

- A new per-save setting, **Advanced defense**, off by default. It sits with the others: the head coach Settings screen, the quick-game pre-game screen (as the catch ring does), and the pause menu. It's stored in the save and its save code like the other settings. Old saves load with it off.
- Changing it mid-game takes effect on the next defense point.

### Text to update

- How to Play: the defense bullet ("Lose the disc and your line plays defense. Call Person or Zone and watch it play out.") describes both modes.
- README: the Playing and Settings sections mention advanced defense.
- The settings descriptions.

## Testing (what "done" means)

- A headless harness: N defense points per difficulty and per mode, reporting their scoring rate, median and 90th-percentile point length, and how the result splits across blocks, interceptions, drops, throwaways, stalls and goals. Scoring rates land near the targets above.
- Each control measurably moves outcomes in the direction described (for example, more pressure gives more point blocks; a heavy poach gives more lane Ds and more completed dumps), measured over many points with the other controls fixed.
- Browser tests on laptop and phone: an advanced defense point plays on the field at 1.5×, the controls respond on click, tap and keyboard, and the point ends correctly both ways (their score; your D, then your possession at the right spot).
- A simulated defense point produces a play-by-play whose names and events match the event log, with no "undefined", across many points.
- Stats: your defenders' Ds show up in the post-game and season stats.
- The setting persists in a head coach save, its save code and the quick-game pre-game screen, and old saves load with it off.
- All existing regression suites pass, except where they click the old "Call the D" buttons or call `simDefense` directly. Those are rewritten to check the same things through the new flow. Offense is unchanged (compare the existing offense measurements before and after).

## Left to the builder

- Exact numbers for the sliders' effects, the auto-thrower and the coach's rules, set by the harness measurements.
- How the side swap is organized in code (a flag plus checks, helper functions such as "is this entity mine", or both).
- Keyboard keys, if any clash.
- Exact play-by-play wording, within the rules above.
- The control row's visual design, in the game's existing style (pixel display type, the existing palette and button styles).
- The version number: this is a big update (Version 48).
