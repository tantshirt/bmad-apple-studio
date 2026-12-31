---
name: ios-game-market-test
description: Plan, read or repeat a small paid ad test for one free iPhone game. Use when someone asks whether an iOS game is worth building further, wants to buy a first few hundred players, has test results to interpret (cost per player, day-1 return, earnings), asks what to fix first when players leave, wants to test again after a fix, or asks whether to spend more on ads. Not for running large campaigns.
---

# iOS game market test

A small test answers one question: **do strangers in one country install this game cheaply and come back the next day?** It also shows whether they earn back their cost, in that country only.

**The person has:**
- A game, no test yet: **Mode 1, Plan**.
- Test numbers, with or without a card, ours or not: **Mode 2, Read**.
- A finished test, then one change: **Mode 3, Re-test**.
- "Can we spend more?": **Money table**, after reading the last test.

**Open these when a step says so:** `test-card.md` (the form, and the result form), `benchmarks.md` (outside numbers), `kit.md` (calculator, privacy steps, events, earnings, worked examples).

## Rules for every mode

1. **Money is Dre's call.** Agents prepare campaigns. Dre approves every launch, budget and increase, signed with name, date and amount. Never create, start, raise or restart a campaign. (On another team, read "Dre" as the owner.)
2. **Lines first.** Once spending starts, the "good" lines don't move.
3. **One of everything:** one channel, one country, one version at a time. Then downloads minus the usual daily number is a usable count, even when attribution is late.
4. **Label every number:** measured, sourced, or "our judgment". Re-check any benchmark over six months old before using it. Missing numbers are "unknown", never a guess that looks measured.
5. **Show counts and a range:** "75 of 300, 25%, likely 20-30%", never just "25%". **Ranges for players who came back (day 1, day 7) are 95%. All others are 80%:** cost, worth, growth, `change()` and the no-ads week inside `day1()`. Label each.
6. **Stay inside the rules.** Real gameplay in ads. No paid or rewarded installs. No reward or locked feature to push people into Apple's tracking prompt.

A cut-off with no source beside it is our judgment (listed in `benchmarks.md`). Save files as `market-tests/<game>/round-<N>-card.md` and `round-<N>-result.md`, unless the project has its own place.

# Mode 1: Plan

**Comes out:** a filled `test-card.md` waiting for a signature, or the one to-do item that blocks it.

### 1. Six questions about the game

| Ask | What the answer changes |
|---|---|
| **How does it earn:** ads, purchases, both, nothing yet? | Purchases: skip ads-seen, and expect "not clear" on earnings, because few people buy. Nothing yet: growth money stays $0. |
| **Who is it for?** Describe one player on the card. | **The player** shapes the country, build, strangers, ads and more; the card lists it all. Some children: legal check before any SDK. Mainly children: stop. Apple says those apps "should not" include outside ads or analytics, with limited exceptions (1.3, 5.1.4); ruling this plan out is our decision. |
| **How often would a happy player return? Does it end?** | Weekly, or finished in one sitting: day 1 makes a good game look bad. Choose another measure and line now (day-7 return, share who finish): `kit.md`, "Another measure". |
| **Does it need other players or a server?** | Avoid empty lobbies: add computer opponents. Test the server. |
| **Is it already live?** | Count new players only. Past earnings are evidence for the money table. |
| **Do we own every name, character, car and song?** | If not, replace it before release (Apple 5.2.1). |

### 2. Choices that go into the build

- **Country:** the cheapest in `benchmarks.md` where the player owns an iPhone and can read the store page and game as they are. For a hypercasual game with little text, **India**. Dre wants to grow elsewhere? Test there if the cap fits; if not, that country needs its own round before growth.
- **Fit the player:** text, controls and run length for their phone and moment.
- **Genre row:** choose from how the game plays, before seeing prices. Two fit? Take the lower cost and higher day-1 figure.
- **Channel:** Meta by default, or one where the team already has a working account.
- **Consent, tracking prompt, SDKs, privacy details:** follow `kit.md`, "Privacy steps".
- **Events:** build the list and the day-1 count in `kit.md`, "Events". Define one "run": a race, a level, a match, a chapter.

### 3. Is it ready?

**Before any money:** no launch crashes on old iPhones, ads load, events arrive, store page ready, test card filled in. Every item needs a yes. A "no" is the next to-do item, and there is no campaign yet.

- [ ] **Free, and live on the App Store** in the test country, not TestFlight. **Store page ready.**
- [ ] **One good minute, finished:** a small complete game, not a demo.
- [ ] **Ten strangers** like the player, outside the team, try a fresh install with no help, three on the oldest iPhone. **Pass: 7 start a second run unasked.** Record that first. Only then ask them to play on until every permission screen has appeared. If 2 or more stop at one question, rewrite it. After a fail, use ten new people. Never pay TestFlight testers (Apple 2.2).
- [ ] **A reason to return that belongs to this game** (`kit.md`, part 6). Book a second visit for the next day in advance, without saying why. The card says how to run it. **Pass: 7.** A game that ends: use the card's "reason to finish" instead.
- [ ] **Oldest supported iPhone,** real device, release build: 10 cold starts, 15 minutes of play, one run offline, one in Low Power Mode. A game that ends: also play to the ending. No crashes.
- [ ] **Data works:** "yes" sends every event, "no" sends nothing, a forced crash and a next-day return show up, and events arrive in `kit.md` order on a fast phone and an old one. Close an ad, play a run and leave: all of it reaches the server without reopening the game.
- [ ] **Full-screen ads,** if any: none in the first 3 minutes of play or before the permission questions, then at least 2 minutes of play between any two interruptions, questions included. Only after a run, never at the start of a level (our rule, not Apple's). They load on an old and a new iPhone. None loaded in play: skip it. Clearly an ad, easy to close and report (Apple 2.5.18). App approved by the ad network.
- [ ] **Age rating:** Apple's age questions are answered truthfully for this game (2.3.6), and the ad network's content limit is no higher than the game's rating (2.5.18).

### 4. The no-ads week and the outside world

Pause all promotion until the Read. Record 7 days: first-time downloads a day, share tracked, day-1 return, earnings per tracked player. Under 10 tracked players? Go on to 14 days, then stop. Still under 10? Warn Dre: day 1 will probably read "Unclear".

Fill in the card's **outside checks**. If something will land during the test, move the dates, or write which number it could move.

### 5. Lines and money

Ask Dre for **the most for this test** and the **loss limit**: the most Dre can lose on this game in total, tests and growth together. No loss limit, no test. All amounts include tax and fees.

| Item | How to set it |
|---|---|
| **Highest OK cost, M** | Benchmark cost × 1.5. No benchmark: the most for this test ÷ installs needed, labeled "what we can afford". |
| **Fail line, T** | Paid iOS day-1 benchmark for this genre and country, as a whole number. No match: 30%. |
| **Pass line, F** | 22%. Our judgment. Change it for this game only on the card, before spending. |
| **Installs needed** | 300 ÷ share tracked. Unknown share: 80%, so 375. Aim for 300 **tracked** in one country: then a 30% result means about 25-35%. |
| **Cap for this test** | Installs needed × M, but never above Dre's most for this test. |
| **First spend** | Installs needed × benchmark cost, but never above the cap. No benchmark: two thirds of the cap. |
| **Test ceiling** | 3 × the first card's cap, but never above the loss limit. All paid iPhone testing counts, including any before this card; other platforms count only toward the loss limit. Already passed? Dre signs a ceiling that shows the old spending, or there's no test. |

`benchmarks.md` has 11 of these worked out.

**Smaller budget?** Tracked players = budget ÷ M × share tracked. Under 100 can't be a Stay: offer a cheaper country, waiting, or a test that only catches big failures. Never lower the lines.

**One top-up per game:** rules on the card. Decide **before anyone looks at day 1**.

### 6. Is this test worth buying?

**Would the answer change anything?** Complete the card's "If they stay, If they leave" line. Same answer twice: don't run it.

**What are the odds?** Show Dre `kit.md`, part 2. With T 35%, a game exactly at T reads Stay 93 times in 100; one at 30% still does 41 times. Stay means good enough to keep building, not as good as the benchmark.

**Could a player pay back?** Break-even is ads income plus purchases after Apple's cut, per bought player, over a stated number of days (7, then 28), against cost per player. Use the benchmark cost, or M if there is none.
- **Ads:** needed per 1,000 shown = cost ÷ share who allow ads (80% if unknown) ÷ ads each of them sees in 7 days × 1,000.
- **Purchases:** `buyers()` gives the share who must buy to break even, and the larger share needed to *prove* it at this size. In between, expect "not clear" even if the game pays. A game at exactly the larger share proves it half the time.
- **Both:** add expected ad income and purchases after Apple's cut, per bought player, over the same 7 (then 28) days. It breaks even when the sum reaches the cost.

Over twice what you've measured in your own games? Tell Dre: "This can show if people like the game. Buying players at this price is unlikely to pay."

### 7. Ads and campaign, for Dre to launch

- **3 to 5 short vertical ads** of real gameplay from this version, each with a different **opening idea**: a near miss, a satisfying success, an obvious mistake. Start from what the player already plays. One ad group. An ad with under 1,000 views is **not tested**, not bad: the channel picks favorites early.
- iOS install campaign, one country, minimum age to fit the player, optimized for installs, 4 full days from 00:00 UTC.
- **Total (lifetime) budget = first spend**, less added tax and fees. Not a daily budget. Set the account's spending limit to match.

### 8. Sign, freeze, watch

Until the Read, change nothing: no app update, store edit, remote setting, new ad or price. Check every morning and evening:

| You see | Do |
|---|---|
| **Crashes** among tracked players (`last_launch_failed` or `last_run_crashed`) reach the card's crash limit. Apple's own report can take five days | **Stop.** Go to Read. |
| **Runaway cost:** half the first spend is gone and cost is "Expensive" | **Stop.** Go to Read. |
| **Silent exits:** last event, over an hour old, is before `game_ready` or in an unfinished run, for 5+ players and a share 3+ points above the no-ads week (or strangers' test) | **Pause and look:** fresh installs on old and new phones. |
| **Tracked share** 15+ points below the card, on finished days | **Pause and look,** the same way. |

No fault after a look: Dre resumes the same campaign for the lost hours. Fault: go to Read. Ignore early day-1 numbers.

**Read** 5 days after the last ad stops (other measures: `kit.md`). **Day 7 and earnings:** 8 days after. **Day 28:** 29 days after.

# Mode 2: Read

**Comes out:** the result form in `test-card.md`, ending in one action, one owner, one date.

### 1. Collect, then apply the limits

Collect what the result form asks for, day by day. **Bought players** = first-time downloads − background per day × days of ads.

**"PROMISING at most"** turns a COMMIT into LOOKS PROMISING and leaves other verdicts alone. **Several rows? The strictest decides:** no verdict, FIX (crash), NOT ENOUGH DATA, Unclear, PROMISING at most. Do every repair.

| What you find | Do this | Limit |
|---|---|---|
| Android test | Counts and ranges. If lines were set beforehand: met, missed or too close. The card's crash limit applies. A line missed, the crash limit reached, or over 10% of ads not ready: buy no more there, repair the crash, then ad loading, then the biggest leak (step 6). Next: Plan a first iPhone card. | No verdict |
| iPhone test with someone's own lines | Report against those, then read as "no card". | PROMISING at most |
| No card | Set lines by Plan step 5, but with no benchmark set no cost line. Its spend counts toward the ceiling. It isn't the "first unclear round". | PROMISING at most; no cost line: cost Unclear |
| Several countries, channels or versions | Read each alone. | Can't split: NOT ENOUGH DATA |
| Genre, country or another fact behind the lines is unknown | With or without a card, set lines from every `benchmarks.md` row it could be and read against each. Ask for the fact. | Same call: PROMISING at most. Different: Unclear |
| Two sources disagree | Run both. The original invoice, App Store report or raw events settle it. | Calls differ: Unclear until settled |
| A number looks calculated, not counted (installs that equal spend ÷ cost) | Ask for the count. Don't use it to confirm its own source. | PROMISING at most |
| Day 1 is only a percentage | Returners = players × percentage. | PROMISING at most; no player count: Unclear |
| Day 1 defined differently, or the wrong measure for this game | Recount from raw events; use the card's measure. | Can't recount, or a measure chosen after seeing results: PROMISING at most |
| Another measure, on a signed card | Add "the line is our own". | PROMISING at most, until a second carded round with the same measure and lines is Stay again |
| No spend. (Price and player count given? Multiply them, and use the "looks calculated" row instead.) | Get the invoice. | Cost Unclear |
| No App Store downloads, or no background | Use the channel's installs, or count all downloads as bought (flatters cost). Say how many background downloads a day would change the cost call. | PROMISING at most |
| Background known, its day-1 return not | Give `day1()` 0 and 0 for the week. | Only what `day1()` says |
| Day-1 players equal bought players, or nobody says who was tracked | Run `day1()` twice: with no background, then with all the test's background downloads. | PROMISING at most; calls differ: Unclear |
| No analytics of ours | App Store Connect retention, with its device count. | PROMISING at most; none: day 1 Unclear |
| Crash limit reached, or a look found a crash or freeze | Report cost; mark day 1 "not judged". Then try `call()` as `kit.md` says for crashes. | FIX (crash) |
| Another fault: tracking, wrong country | Name it. | NOT ENOUGH DATA |
| Version, store page, ads or settings changed mid-test | Read only players from before the change. | Under 100 tracked: NOT ENOUGH DATA |
| Under 70% of downloads tracked, or 15+ points below the card | Look for a crash, broken events or a refused question. | Under 70%: PROMISING at most |
| Background over 10% of downloads | Redo `cost()` with background doubled. | Call changes: cost Unclear |
| `untracked()` is within 10 points of the tracked rate (line F after a Stay, T after a Leave) | Say untracked players could decide this. | Stay: PROMISING at most. Leave: day 1 Unclear |
| Confirmed outside cause (step 3) | Repeat on clean dates, under the ceiling. | COMMIT: PROMISING at most. Others: NOT ENOUGH DATA |

### 2. Calculate and make the calls

Use the calculator in `kit.md`; run its self-check first. Ranges cover only luck.

- **Cost,** from `cost()` (80% range). **Cheap:** high end at or below M. **Expensive:** low end above M. **Unclear:** the rest.
- **Day 1,** from `day1()` (95% range). **Leave:** high end below T. **Stay:** low end above F, and 100+ tracked players (our extra guard). **Both true? It's Leave:** a clash is never a pass. Fix and re-test, don't scale. **Unclear:** the rest. `day1()` removes a likely low and high number of background returners; if the call differs between them, it's Unclear.
- **Ads seen:** per player, share who saw one, and not-ready rate = `ad_not_ready` ÷ (`ad_not_ready` + `ad_shown`). Over 10% is a loading fault. This never changes the verdict.

Repeat the day-1 call with T 5 points lower, then 5 higher. F stays. If it changes, write "This depends on the benchmark being right."

### 3. Outside causes, for good results too

Go through cost and day 1 day by day with `kit.md`, "Outside causes". **A confirmed cause needs a date, a source, and a number it could have moved.** Without all three, the verdict stands; list the suspicion. A game gets this excuse once; next time, only a COMMIT is limited.

### 4. Give one verdict

| | Stay | Leave | Unclear |
|---|---|---|---|
| **Cheap** | COMMIT | FIX | NOT ENOUGH DATA |
| **Expensive** | CHANGE THE AD | CHANGE THE IDEA | CHANGE THE AD |
| **Unclear** | NOT ENOUGH DATA | FIX | NOT ENOUGH DATA |

**Unclear again in a second carded round, with nothing broken?**
- **Day 1:** still Unclear, so the table above stands. Never round it to a Stay or a Leave. Buy no third round of the same size: Dre signs a larger one under the ceiling, or you build without ads.
- **Cost,** with a Stay: compare spend ÷ bought players with M. PROMISING at most.

### 5. Act on it

| Verdict | Next step |
|---|---|
| **COMMIT** | Build for about two weeks, then run a new carded round. A game that ends: make the next one. Day 7's high end below its benchmark? Build something for days 2-7. |
| **LOOKS PROMISING** | Build for a week at most. Remove the reason for the limit (cost unclear twice: a quieter background or more players), then run one new round. Same reason again: no more paid rounds for it. Dre chooses: two weeks of building, "decided on partial data", or stop. |
| **FIX** | Stop buying test players. Step 6, then Re-test. |
| **FIX (crash)** | Repair, redo the readiness list, then a fresh first test, new card. Doesn't use up a fix. |
| **CHANGE THE AD** | Under 1 tap per 100 views: new opening ideas. Taps fine, under 20 downloads per 100 taps: new icon and first screenshots. Both fine: another country. Expensive twice: CHANGE THE IDEA. |
| **CHANGE THE IDEA** | A different game (new ceiling) or a clearly different hook (old ceiling). Keep the code. |
| **NOT ENOUGH DATA** | Collect every free missing fact and read again. Repair any fault, then price one new signed round. No top-up once day 1 is seen; never pool rounds. |

**Ceiling reached?** Paid testing of this game ends. Build without ads, or stop; say the question stays open. Only COMMIT plus Grade A lets Dre sign a new ceiling, within the loss limit.

### 6. What to fix first

Count tracked players reaching each step, and every step before it, on their first day:

| Step reached | If many are lost here, look at |
|---|---|
| 1. `first_open` → `game_ready` | Launch crash, slow loading, old iPhones |
| 2. → `first_input` | Menus, unclear controls, too much text |
| 3. → first `run_end` | Too hard, too slow, confusing goal |
| 4. → second `run_start` | Slow restart, no reason to retry |
| 5. → 3 minutes played | Repetition, no new challenge |
| 6. → back on day 1 | "Fine on day one, gone the next" |

- 20% lost at step 1: fix that first.
- **Our own screens.** `left_at()` (`kit.md`) shows who left at each question or during ads. Fix a screen next only if 30 or more players saw it, it lost 20% or more of them, and it lost more players than any of steps 2-5 that loses 20%. If not, write it down and leave it. Fixing one uses up a fix.
- Otherwise, of steps 2-5, take the **largest share** lost from the step before, if 20% or more. Others within 10 points: take the earliest.
- None loses 20%: it's step 6, or the card's other measure.
- No step counts: watch five new people like the player; fix the first place two stop.

Watch two new people there: counts say where, not why. Write **one** fix: "We think players leave at ___ because ___. We will change ___. We expect ___ to move from ___% to ___%."

**Fine on day one, gone the next:** `kit.md`, part 6, tells ads from no reason to return.

### 7. Grade the earnings

From 8 days after ads stop, whatever the verdict, `kit.md`, "Earnings", gives **worth** per bought player: low, middle, high. Then use the money table. The 28-day reading replaces this one.

# Money table

Every request to spend more is answered here. "Last spend" is the most this game has spent on one test or growth card in this country and channel. A stopped card counts for what it spent.

**When real earnings from matching players are above today's high cost, Dre may sign for a growth step. Doubt decides how big the step is, never whether there is one.**

1. **Confirm the match:** `kit.md`, "Does it match?". Fact missing, or not yet day 8? Name the amount and say "sign only after this is confirmed".
2. **Compare earned with the last round's high cost.** Earned is middle worth from this test, or total ÷ all players from elsewhere, with nothing taken off for doubt.
3. **Use the highest row that fits.** Grades don't add up.

| Ask, or evidence | Most Dre may sign for | Stop line |
|---|---|---|
| **Finish this test** | One top-up (Plan step 5) | M |
| **Another answer:** new round or Re-test | A new card's cap, under the ceiling | M |
| **Growth, Grade A: proven here.** Low worth ≥ high cost, and the ad network's month is closed | 2 × last spend | Low worth |
| **Grade B.** Earned beats high cost, from 100+ buyers, or 1,000+ players for ads | 1 × last spend | Earned |
| **Grade C.** Same, from 30-99 buyers, or 300-999 players for ads. Or fewer, if *cautious worth* (`kit.md`) beats it too, with 10+ earners | ½ × last spend | Earned |
| **Grade D.** Same, from fewer, number of people unknown, or another game of ours | ¼ × last spend (⅛: `kit.md`, part 8) | Earned |
| **Grade E.** Earnings unknown, no match, or earned doesn't beat high cost. Web figures, targets, hopes | $0 | None |

**Adjust the growth amount:**
- **Verdict.** COMMIT: all. LOOKS PROMISING, NOT ENOUGH DATA or CHANGE THE AD: half. No Read yet: Read first.
- **$0 for now:** FIX or CHANGE THE IDEA, until a new round isn't a Leave (that's a fail, not doubt); a crash or broken tracking, until a clean round; a Re-test running; no loss limit left.
- **Few earners.** Five players brought over half the money, or under 10 people bought: not Grade A. Grade A from under 30 buyers, or under 300 players for ads: 1 × last spend, not 2 ×.
- **Loss limit.** Never sign above what's left. Growth counts toward it, not the test ceiling. Only Dre can raise it, in writing, between campaigns.
- **Next step up:** only when the new players' own earned beats their own high cost. Outside evidence works once per game.
- **Same country and channel only.**
- **Growth step or new round?** Free facts first, then one at a time. A step that buys 30 or more players can go first; its ads must stop before the next no-ads week starts. Otherwise price the round.

**Too small to read?** Divide the amount by the last price per player.
- **Half buys under 30 players, but the whole buys 30 or more:** don't split it. It's spent once, with no second half.
- **The whole buys under 30:** Dre may still sign it, spent once. Say what it buys, and recommend holding it. Then do the first that's possible: collect free evidence that could raise the grade; price a carded round, if the ceiling allows; wait. Never round the amount up.

**Fill in the growth card** in `test-card.md`. **Answer Dre** with the last lines of the result form. At $0, say why and what would change it, often free: day 28, the closed ad month, a per-player report. Asked for more? Say so; don't prepare it.

**High worth below low cost at 28 days, and no better grade?** Stop buying at this price: raise earnings, find cheaper players, or grow without ads. A COMMIT to build can stand.

# Mode 3: Re-test

**Path**
1. **Change one thing.** After a fix: new version, same ads. After an ad or store change: same version.
2. **Keep the rest:** country, channel, lines, size, days, starting weekday. Repeat Plan steps 1-4, with a new no-ads week.
3. **New players only,** new card, new signature. If the first spend doesn't fit under the ceiling: no paid round. Release the fix, watch unpaid players, and say paid testing has ended.
4. **Check the size can show it.** To catch a gain 4 times in 5, each round needs about 755 tracked players for 5 points, 295 for 8, 190 for 10.
5. **Read it twice:** by Mode 2, and with `change()` (80% range) against round 1, for day 1 **and** the fixed step. Range all above 0: better. All below: worse. Otherwise: can't tell.
6. **Decide** by the first true row.

**Comes out:** a result form and one row from this table.

| Result | Next |
|---|---|
| Verdict isn't FIX | Follow it, as in Mode 2. |
| Two fixes used, still FIX | CHANGE THE IDEA. More rounds are more chances to pass by luck. |
| Day 1 or the fixed step is worse | Undo the fix. Choose the second from Read step 6. |
| Day 1 better, still FIX | Keep it. Choose the second from Read step 6. |
| Fixed step better, day 1 can't tell | Keep it. Use the second on "Fine on day one, gone the next", unless a step still loses 35% or more, or the crash limit is reached. |
| Neither moved | The fix missed. Watch two new people there, then choose the second from Read step 6. |

Check outside causes on both rounds. Another measure? It replaces day 1 throughout.
