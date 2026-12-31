# Test card: ____________ round ___

Fill in every line before spending. Write "unknown" rather than leaving a gap. After signing, nothing changes until the result is read. How to set each number: `SKILL.md`, Mode 1. Buying growth, not a test? Use only the growth card near the end.

**The question:** Do iPhone players in ____________ install this for $______ or less, and do enough come back the next day? **Pass:** the low end of the day-1 range is above F, ____%. **Fail:** the high end is below T, ____%. Both at once is a fail. Anything else: not enough data.

**If they stay, I will** ____________________ **If they leave, I will** ____________________ (Same answer twice? Don't run the test.)

|The game itself |Answer |What it changes in this plan|
|---|---|---|
|How it earns: ads, purchases, both, nothing yet | ||
|Who it's for (mainly children: stop). Our player's age, games now, phone, when and where they play | |Country, controls and text, strangers, opening ideas, icon and first screenshot (show the moment this player would pick the game for), lowest ad age, the game's own App Store age rating, the ad network's content limit to match it, calendar (their school terms, paydays, holidays)|
|How often a happy player returns; does it end? | |Measure used: day 1 / other: ______|
|Needs other players or a server? | ||
|Already live with players? | ||
|Do we own every name, character, car and song? | ||

|Setup ||
|---|---|
|Genre row used, and the date it was checked (over 6 months: check again); app version and build ||
|One "run" in this game is ||
|Country, and why; language of game and store page ||
|Channel, and iOS measurement method ||
|SDKs in the build; Apple's tracking prompt needed? (yes / no, why) ||
|Ads start / stop (4 full days, from 00:00 UTC) ||
|Read on (last ad + 5 days) / day 7 and earnings (+ 8) / day 28 (+ 29) ||
|No-ads week: downloads a day / tracked / came back / earned per tracked player / purchases a day ||

|What "good" means |Number |Source, or "our judgment"|
|---|---|---|
|Highest OK cost per player, **M** |$ ||
|Fail line, **T:** paid iOS day-1 benchmark, this country and genre (30% if none) |% ||
|Pass line, **F:** 22% unless changed here, and why |% ||
|Tracked players wanted (300; under 100 can't be a Stay) | ||
|Share of downloads we expect to track (80% if unknown) |% ||
|Installs needed (players ÷ share) | ||
|Likely day-1 range at this size, 95%, from `stay()` (30% of 300 tracked: 25-35%) |____% to ____% ||

|Could a player pay back? |Number|
|---|---|
|**Ads.** Ads we expect each player to see in 7 days ||
|If ____% allow ads, each of them must earn at least (cost ÷ that share). |$|
|So we need, per 1,000 ads shown (that figure ÷ ads × 1,000) |$|
|**Purchases.** What we keep from one |$|
|Break-even: this share must buy |____% (____ of ____ bought players)|
|To *prove* it in this test. In between, expect "not clear yet", even if the game pays |about ____% (____ of ____)|
|**Both.** Ads $____ + purchases $____ per bought player over ____ days, against cost $____ |$|
|What we have measured before, or "never measured" ||

|Outside checks, from ads start to the last player's next day |Found, and where I looked |Number it could move|
|---|---|---|
|**Calendar:** public and school holidays, exams, big matches, elections, paydays | ||
|**Ad market:** shopping season, rival launch, new account or payment problem, new fees or taxes, currency | ||
|**Store:** page language, rating and reviews, download size, minimum iOS, name clash, being featured | ||
|**Attention from elsewhere:** our posts, creators, press, links from our other games, friends installing | ||
|**Technology:** new iOS or iPhone, ad network approval, analytics, server or App Store outage | ||

|Ad |Opening idea, in one sentence |Real gameplay from this version?|
|---|---|---|
|A | |yes / no|
|B | |yes / no|
|C | |yes / no|
|D, E (optional) | |yes / no|

**Ready?** Every box must be ticked.

- [ ] Free and live on the App Store in this country; store page ready; complete small game; not for children
- [ ] Strangers like our player: ____ of 10 started a second run unasked (pass: 7). Stopped at Screen 1 ____, ads screen ____, Apple's prompt ____. Seconds to first control: ____ (old phone ____). Signed by ____________, not the maker
- [ ] Reason to return: ____________________ **Take it away:** the game plays differently without it. **Listen:** on visit one, ____ of 10 mentioned the game itself unasked; their words: ____________
- [ ] **Second visit, next day.** Hand back the same phone, progress kept. Say only "it's yours for five minutes". ____ of ____ started a run untold, before or instead of collecting anything, then tried to beat, finish or see something. **Pass: 7.** Fewer than 8 came: "not run"; find more.
- [ ] **Strangers' schedule.** Phones: ____ (oldest: ____). Each phone keeps one person's progress until their second visit; only then wipe it. With three phones, allow five days. Before each first visit, Screen 1 appears, a new ID is made and Apple's prompt can appear; if not, erase the phone. Person / phone / visit 1 / visit 2: ____ All finished before the no-ads week, and left out of every count. Build changed? Start again with ten new people.
- [ ] **Only for a game that ends, instead of the two boxes on returning: a reason to finish.** Book each of the ten for one session half as long again as the game, and say they can stop at any time. ____ of 10 reached the ending without being pushed. **Pass: 7.** What they said, and who asked for more: ____
- [ ] Oldest supported iPhone: model ____________, 10 cold starts, 15 minutes of play, offline and Low Power runs, no crashes, at launch or later
- [ ] All events seen from a "yes" install, in order on a fast and an old phone; nothing from a "no"; next-day return and forced crash seen
- [ ] Consent screens as in `kit.md`; network traffic matches them for every combination of answers; privacy policy, App Store privacy details and the off switch done
- [ ] Full-screen ads load on an old and a new iPhone, and follow the rules in Plan step 3 (or no ads in the game)
- [ ] App Store age rating: ____ Ad network's content limit: ____ (not higher). Lowest age in the ad campaign: ____
- [ ] No update, store edit, sale or other promotion planned until the read date
- [ ] Channel limits, minimum budget, fees and account status checked in the ad account today

**Crash limit:** 3 (up to 50 tracked), 4 (51-100), 6 (101-200), 8 (201-300), then 2 more per extra 100. If only a third of crashed players reopen the game, it catches a 5% crash about 1 time in 5. Other stop lines: Plan step 8.

**My guess before we start:** cost $______, day 1 ____%

**Re-test only.** The one thing changed: ____________ Step we expect to move: ____________ from ____% to ____%. Last round: ____ of ____ came back. Fixes used so far: ____ (stop at 2)

|Money, as billed, with tax and fees |Amount|
|---|---|
|**Loss limit:** the most Dre can lose on this game, tests and growth together |$|
|**First spend.** The campaign budget is this, less added tax and fees |$|
|**Cap:** the most this test can spend, top-up included |$|
|Top-up already used on this game? If yes, the cap is the first spend |yes / no|
|**Spent on testing so far**, all rounds |$|
|**Test ceiling** (never above the loss limit) |$|
|Left under the ceiling if this test spends its cap (must not be below $0) |$|

**Approved by Dre.** I approve a first spend of $________. I have seen the cap, the ceiling and the loss limit. Anything past the first spend needs my second signature.

Name: ____________________ Date: ____________

**One top-up per game.** The day after ads stop, if bought players are below installs needed, Dre may buy **the missing installs × the price paid so far**, up to the cap. At most 4 more days, nothing else changed. Decide **before anyone looks at day 1**. No top-up during a crash or tracking problem, or if under half the installs came: find out why.

Day 1 has not been looked at. Installs needed ____ − bought so far ____ = missing ____ × price so far $____ = $________. Total for this test $________ (not above the cap).

Name: ____________________ Date: ____________

---

# Growth card (only for a grade A to D in the money table)

| ||
|---|---|
|Grade, and the evidence in one line; anything still to confirm ||
|From elsewhere: number of players or buyers; days covered; day-7 figure; grades taken off, and why ||
|Verdict of the last round, and last spend (the most spent on one test or growth card here) ||
|Most the table allows, after adjusting |$|
|**Loss limit left** = limit − everything spent on tests and growth, any platform + earnings from bought players that have reached the bank. Credit each card with no more than it spent; money still owed is zero |$|
|**Signed amount** (not above either) |$|
|**Can it tell us anything?** Signed amount ÷ last price per player = ____ players; half = ____. Half under 30: don't split it. Whole under 30: too small to read, see the money table ||
|**Campaign budget now:** half, or all of it if it's spent once |$|
|**Stop line** per player |$|
|**Odds,** only if it's split: if the price stays at $____, the second half is released about ____ times in 100 (`release()`). **Under 50? Sign for the first half only, and treat it as the whole amount:** spent once, no second half ||
|**At worst** you lose all of it |$|
|**If these players earn half of what the last ones' low end says,** you lose amount × (1 − ½ × low worth ÷ stop line). Low worth unknown: use 0 |$|
|Date these players get their own grade (last ad + 8 days) ||

**Brakes**
1. Budget **half** the signed amount, unless it's spent once. When the half is spent, stop, wait for the last day's downloads, and run `cost()` on this half alone.
2. High cost at or below the stop line: Dre releases the second half. Anything else: $0. Also $0 if these players' high worth is below what the earlier ones earned at the same age.
3. The stop table in Plan step 8 applies, with the stop line in place of M. This also covers an amount spent once.
4. When the card is spent, growth returns to $0. Eight days later, grade **these** players alone; averaging hides a rising cost.

**Approved by Dre.** I approve the campaign budget above. I know all of it can be lost, and that the money comes back after ____ days, if it does.

Name: ____________________ Date: ____________

**Second half.** First half: $____ bought ____ players, likely $____-$____ each (80% range). High cost is at or below the stop line, and there's no crash stop: yes / no. (No: $0.)

**Stopped?** Best guess $____ a player is above / below the stop line. Below: record "price not proven". Often it means too few players to be sure, not evidence against the game.

Name: ____________________ Date: ____________

---

# Result form (fill in at the Read)

```text
VERDICT: <COMMIT / LOOKS PROMISING / FIX / FIX (crash) / CHANGE THE AD / CHANGE THE IDEA / NOT ENOUGH DATA / no verdict: Android>
In one sentence: <what happened, for someone who missed the test>
Limits that applied: <rows from the limits table, or none>
Warnings: <depends on the benchmark, day 1 weak even without the crash, or none>
Cost: $<spend> / <N> bought = $<x>, likely $<low>-$<high> (80%), line $<M> → cheap / expensive / unclear
Bought: <downloads> first-time downloads − <background> background
Day 1: <back> of <n> paid = <x>%, likely <low>-<high>% (95%), fail line <T>%, pass line <F>% → stay / leave / unclear
Background taken out: <g> tracked players; paid returners between <least> and <most>
Tracked: <n> of <downloads> (<x>%); untracked players would need <x>% day 1 to change this
Each ad: <views, taps, downloads if known, tested or not tested>
Steps: <count at each step>; biggest leak: <step>, <x>% lost
Crashes and silent exits: <counts>
Outside causes: <checked, found, date and source>
In-game ads: <shown per player>, <share who saw one>, <not-ready rate>
Worth (80%): $<low> / $<middle> / $<high> in <7 or 28> days → grade <A-E>, or due <date>
Sources: channel <n>, App Store <n>, our analytics <n>
What this test can't tell us: <at least one thing>
Next: <one action, one owner, one date>
Money: $<total> spent, $<left> under the test ceiling, $<left> of the loss limit. Approved for the next step: $0 until signed
To Dre, about more money: "Up to $__ (Grade _), $__ of it now. We stop if a player costs over $__. These are new people. If they earn half as much as the last ones' low end, you lose about $__. At worst you lose all $__. We'll know what they earn 8 days after the ads stop, not before. To raise the grade we need __; the cheapest way is __."
```
