# Working kit

Open the part `SKILL.md` names. Cut-offs with no source are our judgment. Ranges from `stay()` are 95%; every other range is 80%.

1. Calculator · 2. Odds before you pay · 3. Privacy steps · 4. Events · 5. Outside causes · 6. Ads or no reason? · 7. Earnings · 8. Does it match? · 9. Worked examples

## 1. Calculator

Save as `calc.py` and run with Python 3. Nothing to install.

```python
from math import sqrt, ceil, exp, log, lgamma

def stay(back, n, z=1.96):            # day-1 range, percent. 95%; every other range here is 80%
    p = back/n; d = 1 + z*z/n
    mid = (p + z*z/(2*n))/d
    half = z*sqrt(p*(1-p)/n + z*z/(4*n*n))/d
    return round(100*(mid-half),1), round(100*(mid+half),1)

def cost(spend, bought, z=1.28):      # cost range, dollars
    if bought < 10: return round(spend/15,3), None
    w = z*sqrt(bought)
    return round(spend/(bought+w),3), round(spend/(bought-w),3)

def change(b1, n1, b2, n2, z=1.28):   # round 2 minus round 1, points
    a, b = b1/n1, b2/n2
    e = z*sqrt(a*(1-a)/n1 + b*(1-b)/n2)
    return round(100*(b-a-e),1), round(100*(b-a+e),1)

def call(back, n, T, F=22):           # the day-1 call; T and F in percent
    lo, hi = stay(back, n)
    if hi < T: return "leave"         # checked first: if both are true, it's Leave
    if lo > F and n >= 100: return "stay"
    return "unclear"

def day1(back, n, bg, wk_back, wk_n, T, F=22):
    # back, n = all tracked players. bg = tracked background players among them.
    # wk_back, wk_n = day-1 returners and tracked players in the no-ads week.
    paid = n - bg
    if wk_n >= 10:
        lo, hi = stay(wk_back, wk_n, 1.28); lo, hi = round(bg*lo/100), round(bg*hi/100)
    else: lo, hi = 0, bg              # week too small: assume none, then all, came back
    rate = wk_back/wk_n if wk_n else back/n
    fit = lambda b: max(0, min(paid, back - b))
    best, least, most = fit(round(bg*rate)), fit(hi), fit(lo)
    a, b = call(least, paid, T, F), call(most, paid, T, F)
    return a if a == b else "unclear", best, least, most, paid

def untracked(back, n, bought, line): # day 1 the untracked need to put everyone on the line
    return round(100*(line/100*bought - back)/(bought - n),1)

def ads(earned, players, z=1.28):     # ad earnings per player: low, middle, high
    # earned = one number per tracked player, zeros included
    n = len(earned); m = sum(earned)/n
    sd = sqrt(sum((x-m)**2 for x in earned)/(n-1)); e = z*sd/sqrt(n)
    share = min(1, n/players)         # low and middle: untracked players earned nothing
    return round(max(0, m-e)*share,3), round(m*share,3), round(m+e,3)

def ads_paid(earned, bg, week, bought, z=1.28):  # the same, with background players taken out
    # bg = tracked background players. week = earnings of each tracked player in the no-ads week.
    n, s = len(earned), sorted(earned); total = sum(s); m = total/n
    err = z*sqrt(n*sum((x-m)**2 for x in s)/(n-1))
    if len(week) >= 10: lo, mid, hi = ads(week, len(week))
    elif bg: lo, hi = sum(s[:bg])/bg, sum(s[-bg:])/bg; mid = m   # week too small: lowest, then highest earners
    else: lo = mid = hi = 0
    low, middle = max(0, total - bg*hi - err), max(0, total - bg*mid)
    return round(low/bought,3), round(middle/bought,3), round((total - bg*lo + err)/(n - bg),3)

def buys(floor, ceiling, bg_units, bought, z=1.28):  # purchases per bought player
    # floor, ceiling = lists of (net units, proceeds per unit in dollars)
    # bg_units = purchases expected with no ads in the ceiling dates
    tot = lambda s: sum(u*p for u, p in s)
    err = lambda s: z*sqrt(sum(abs(u)*p*p for u, p in s))
    units = sum(u for u, p in ceiling)
    bg = bg_units*tot(ceiling)/units if units else 0
    low = max(0, tot(floor) - err(floor) - bg)
    mid = max(0, tot(ceiling) - bg)
    return round(low/bought,3), round(mid/bought,3), round((tot(ceiling)+err(ceiling))/bought,3)

def buyers(high_cost, keep, bought, z=1.28):    # buyers to break even, buyers to prove it
    need = high_cost*bought/keep; u = 1
    while u - z*sqrt(u) < need: u += 1
    return ceil(need), u

def release(price, half, line, z=1.28):         # times in 100 the second half is released
    m = half/price; ok = 0
    for k in range(10, int(m + 9*sqrt(m)) + 20):
        if half/(k - z*sqrt(k)) <= line: ok += exp(k*log(m) - m - lgamma(k+1))
    return round(100*ok)

def left_at(events):                            # one player who never came back that day
    skip = ("session_end", "ad_chance", "ad_revenue")   # done by the app or network, not the player
    i = max(k for k, e in enumerate(events) if e not in skip); last = events[i]
    sure = "" if "session_end" in events[i:] else ", unconfirmed"
    if last == "screen_shown": return "our question" + sure
    if last == "screen_answered": return "unclear: question or game" + sure
    if last in ("ad_shown", "ad_tapped"): return "ad open" + sure
    if "game_ready" not in events: return "loading" + sure
    return "game, after " + last + sure
```

**Self-check.** Run this in the same folder. If any line differs, don't use the calculator.

```python
from calc import *
print(stay(75, 300), cost(52, 380))              # (20.4, 30.2) (0.128, 0.146)
print(day1(83, 332, 32, 7, 28, 35, 22))          # ('leave', 75, 71, 78, 300)
print(day1(128, 332, 32, 7, 28, 35, 22))         # ('stay', 120, 116, 123, 300)
print(call(84, 300, 35, 22), call(90, 300, 35, 22), call(75, 300, 30, 22))  # leave stay unclear
print(untracked(75, 300, 380, 35))               # 72.5
print(change(75, 300, 105, 300))                 # (5.2, 14.8)
print(buyers(0.146, 2.54, 380))                  # (22, 29)
print(buys([(25, 2.54)], [(33, 2.54)], 1, 380))  # (0.118, 0.214, 0.27)
all332 = [0]*200 + [.04]*98 + [.10]*27 + [.60]*7
week28 = [0]*19 + [.04]*7 + [.10]*2
print(ads(all332, 420))                          # (0.021, 0.026, 0.039)
print(ads_paid(all332, 32, week28, 380))         # (0.021, 0.027, 0.042)
print(release(.137, 26, .162), release(.137, 6.5, .146))  # 81 19
print(left_at("first_open session_start game_ready run_start first_input ad_shown session_end".split()))  # ad open
start = "first_open session_start game_ready run_start first_input run_end ad_chance ad_shown".split()
print(left_at(start + ["ad_revenue", "session_end"]))                             # ad open
print(left_at(start + ["ad_revenue"]))                                            # ad open, unconfirmed
print(left_at(start + "ad_closed run_start run_end session_end".split()))         # game, after run_end
```

**How to use each one**

|Function |Put in |You get|
|---|---|---|
|`cost` |Spend; bought players |Low and high cost per player (80%). Under 10 bought: no high end, so cost is Unclear, or Expensive if the low end is above M.|
|`day1` |All day-1 returners; all tracked players; tracked background players; the no-ads week's returners and tracked players; T; F |The call; best guess of paid returners; fewest; most; paid tracked players|
|`call` |Returners; players; T; F |The day-1 call alone (95%), when there's nothing to take out. After a crash, count every crashed player as returned. Still "leave"? Say day 1 looks weak even without the crash, and fix that step in the same release.|
|`untracked` |Paid returners; paid tracked; bought; line |The day-1 rate untracked players would need to put everyone on the line. Below 0 or above 100: nothing they did could change the call. Skip it if nobody is untracked.|
|`stay` |Returners; players |The range for players who came back, any day (95%)|
|`change` |Round 1 returners and players; round 2 the same |The change in points, low and high (80%)|
|`release` |Last price per player; half the amount; stop line |Times in 100 the second half is released if the price holds|
|`left_at` |One player's event names, sorted by running number |What lost them. "Unconfirmed" means no `session_end` arrived: count those separately. A crash reported at the next launch overrides it. After `ad_closed`, see part 6.|
|The rest |See "Earnings" ||

**Tracked background players** = background downloads × the share tracked in the no-ads week. Example: 5 a day × 8 days = 40 downloads, × 80% = 32. No background known: use 0 and take the limit in the table.

If tracked players outnumber downloads, look for reinstalls, team phones or other countries before going on.

## 2. Odds before you pay

Out of 100 tests with cheap players, F 22%. "Ours" is the example setup: 300 paid players, 32 background players, 28 players tracked in the no-ads week, who return at 25%. Each cell is stay / leave / unclear.

|True day 1 |Ours, T 35% |Ours, T 30% |100 paid, 11 background, T 35% |300 paid, no background, T 35%|
|---|---|---|---|---|
|20% |0 / 100 / 0 |0 / 94 / 6 |1 / 84 / 15 |0 / 100 / 0|
|25% |2 / 90 / 7 |14 / 33 / 53 |8 / 46 / 47 |4 / 96 / 0|
|28% |17 / 57 / 26 |50 / 6 / 44 |21 / 22 / 56 |27 / 73 / 0|
|30% |41 / 30 / 30 |76 / 1 / 23 |36 / 12 / 52 |57 / 43 / 0|
|33% |78 / 6 / 16 |96 / 0 / 4 |60 / 4 / 36 |91 / 9 / 0|
|35% |93 / 1 / 6 |99 / 0 / 1 |74 / 1 / 25 |98 / 2 / 0|
|40% |100 / 0 / 0 |100 / 0 / 0 |95 / 0 / 5 |100 / 0 / 0|

Rows can add to 99 or 101 through rounding.

**The pass line is loose on purpose.** With T 35%, a game that is truly 5 points below the benchmark still reads Stay 41 times in 100, and one 2 points below, 78 times. A game at 25% does so 2 times. With T 30%, a game at 25% passes 14 times, and one at 28%, half the time. So a Stay means good enough to keep building, not proof that it matches the benchmark.

A quiet background is free and helps a good game. A no-ads week that tracked 5 players, not 28, cuts a game at exactly 35% from 93 Stays to 19.

## 3. Privacy steps

### What players see

**Screen 1, ours, before the first run.** The game loads behind it and stays visible.

> **Help improve this game?** We'd record how you play, using a random ID. We won't send it to ad companies unless you agree to a later question. Apple may tell one that its ad led to an install, without saying who you are.
> **[ Yes, and play ]  [ No, and play ]**

Same size, same weight. Either button starts the first run at once, with no menu. If another company stores the data for us, name it in that sentence. Ask before the first run, not later: asking later would miss early quitters and make day 1 look better than it is.

**No permission question between the first and second run,** or the step table blames the game for it. Ask the next one at the first break after 3 minutes of play. **One interruption, then two free minutes:** questions and full-screen ads share the same spacing, with at least 2 minutes of play between any two. The first ad comes after every question this build asks.

**The ads screen, ours, only if another company serves ads.** It comes first, before that network's SDK starts. AdMob may collect all of this ([Google][admobdata]).

> **Ads keep this game free.** [Network] gets this phone's ID, rough location, how you use the game and which ads you see, to show and measure ads.
> **[ OK ]  [ No thanks ]**

**Apple's tracking prompt.** Only if the build needs it (below), and only after a yes on Screen 1. The text is the same for everyone, so it must be true for every player. Name only companies in the build, and drop the sentence about one that isn't:

> Lets Meta use this phone's ID and your activity in this game to choose and measure ads. If you allowed ads in this game, it lets [network] do the same.

No to any screen changes nothing in the game. A no to the ads screen means no ads from that network, and the player earns $0. Count that cost.

### What each answer does

Not asked, or never shown, counts as no. Read Apple's answer at every launch; players can change it in iOS Settings.

- **Our events:** on after a yes to Screen 1, whatever else they say.
- **Meta's SDK:** off, unless they said yes to Screen 1 **and** Apple. Then one `activateApp()` call: the install, plus the launch and session length that may come with it. Nothing else.
- **Ad network's SDK:** off without an OK on the ads screen, whatever else they say. With OK and a yes to Apple: on. With OK but no yes to Apple, including everyone who refused Screen 1: **ads without tracking only**. That means no advertising ID and no ID shared across companies. In AdMob, turn off the first-party ID ([Google][admobid]) and personalized ads ([Google][admobppt]). Network can't confirm it? Off.

**What asking costs.** Before building, read Apple's and the channel's current pages. If the campaign reports through AdAttributionKit, use that and follow its first-launch rule. Otherwise prefer SKAdNetwork: Apple reports the install without a player ID. But the app must call it at first launch to register the ad ([Apple][skan]), and ours waits for the yes on Screen 1. So Meta loses credit for players who refuse or quit there. Its SDK hears later still, and never about players who leave before Apple's prompt. The verdict still uses App Store downloads.

### Does this build need Apple's prompt?

One yes means yes ([Apple][att]):
1. Does any SDK combine our players' data with other companies' data to target or measure ads? This counts even if we don't use it for that.
2. Do we read the advertising ID, or share any ID or email with an ad network for targeting?
3. Do we link our data with another company's to measure ads?

Can't tell? Ask the SDK's maker, and leave that SDK out until they answer. All no: don't show the prompt.

### Order on a fresh install

1. Save a "launch started" mark **on the phone only**. All SDKs are off. Start loading.
2. Show Screen 1.
3. **Yes:** make a random ID, send `first_open` and `session_start`, start the first run. Send `game_ready` once the game can be played.
4. **No:** save only that answer. Send nothing.
5. Clear the mark when the game can be played, or when the app goes to the background before that. Otherwise a player who quits at the question looks like a crash. A game that freezes can't clear the mark, so a frozen launch is reported next time.
6. Save each event on the phone before sending it.

**The off switches,** in Settings. Ads: that network's SDK stays off from the next launch. Our analytics, in this order: stop collecting; ask our server to delete the data, using the ID; keep retrying until it confirms; then delete the ID from the phone. This switch also stops every call to Meta's SDK at once and keeps it off at each later launch. We can't take back what Meta already has: say so beside the switch, and link to Meta's privacy settings. Apple's permission stays on until the player changes it in iOS Settings.

|Player |Sent to us |We never see|
|---|---|---|
|Crashes before answering |Nothing. If they reopen and say yes: `first_open` and `last_launch_failed` |Anything, if they never reopen|
|Says no |Nothing |Whether they played, crashed or came back|
|Says yes |All events |What happened before the yes, except a failed launch|

So **downloads minus tracked players is an unexplained gap**: said no, crashed, or never opened it. Don't name one without evidence.

### Meta's SDK

In `Info.plist`, set `FacebookAutoLogAppEventsEnabled` and `FacebookAdvertiserIDCollectionEnabled` to false ([Meta][msdk]). **Keep automatic logging off, even after a yes:** it adds launches and purchases. After a yes to Apple, turn on ID collection, start the SDK and call `activateApp()` once. That reports the install, but may add a launch and session length ([Meta's code][mcode]). If traffic shows more, such as a purchase, leave the SDK out and use SKAdNetwork. On iOS 17 and later with SDK 17 or later, the SDK reads Apple's answer itself, and the setter for `isAdvertiserTrackingEnabled` is deprecated and unused ([Meta][mate]). Set it only for older iOS versions.

Watch the phone's network traffic on a fresh install, for every combination of answers. It must match the words on the screens.

Privacy details in App Store Connect must cover our data and every SDK's. This isn't legal advice: local privacy law and any children's data need a person's check.

## 4. Events

Attach app version, country, device model, iOS version and UTC time to every event.

**Sending.** Save every event on the phone first, with the phone's time and a running number. Send these at once, along with anything still waiting: `game_ready`, `first_input`, `run_start`, `run_end`, `screen_shown`, `screen_answered`, `ad_shown`, `ad_tapped`, `ad_closed`. Send everything left when the game leaves the screen, using iOS's extra background time ([Apple][bg]). Sort by running number, not by arrival.

|Event |Send when|
|---|---|
|`first_open` |The player first allows analytics, on any launch, once. Include days since the first launch.|
|`game_ready` |Once, when **both** are true: the player has said yes, and the game can be played. Include seconds of loading and seconds waited after answering. Ready before the yes: mark it `ready_before_answer`.|
|`first_input` |The player first controls the game|
|`run_start`, `run_end` |Each run: number, seconds played, how it ended|
|`halfway`, `game_finished` |Only in a game that ends: the player first reaches that point|
|`session_start`, `session_end` |The game comes to the front, or leaves it. The end includes seconds since the last full-screen ad and the last `run_end`.|
|`ad_chance` |The game wanted to show a full-screen ad|
|`ad_shown`, `ad_not_ready` |What happened at that chance|
|`screen_shown`, `screen_answered` |The ads screen or Apple's prompt: which, and seconds taken. Screen 1 can't be sent before a yes; watch strangers there.|
|`ad_tapped`, `ad_closed` |The player taps the ad; the ad closes|
|`ad_revenue`, `purchase` |The ad SDK reports earnings; a purchase completes. Include the amount.|
|`last_launch_failed` |The next launch finds the "launch started" mark|
|`last_run_crashed` |The next launch finds a run, or an open ad, that neither ended nor went to the background. Say which.|

For the last one, save an "ad open" mark on the phone at `ad_shown`. Clear it at `ad_closed`, or when the app leaves the screen.

**Same order on a fast phone and an old one:** `first_open`, `session_start`, `game_ready`, `run_start`, `first_input`, `run_end`.

**A session has ended** only if no `session_start` follows within 30 minutes.

**Day-1 return** = players with a `session_start` on the calendar day after their `first_open` ÷ all players with a `first_open`. Use the test country's time zone. Count only players whose next day has fully ended, and only those who said yes on the day they first launched the game: someone who turns analytics on later has already come back.

**Another measure:** the share who return on day N, or finish within N days. The 22% line is for day 1 only, so sign both T and F as your own lines: T is what a good game like this reaches, F about two thirds of T. Read 4 + N days after the last ad. In `day1()`, `call()` and `change()`, count players who did it as the returners, background too. It replaces step 6 of the step table; for a game that ends, add "reached halfway" before it.

## 5. Outside causes

|What you see |What to check|
|---|---|
|One day unlike the others |Holiday, big match, outage, press, a creator's post|
|Price per 1,000 views jumped; taps and installs per view didn't |Sales season, rival launch, new fee, account warning|
|Downloads out of step with spend |Featuring, chart place, another promotion|
|Day 1 fell for background players too |iOS update, server outage, holiday|
|Many taps, few downloads |**Not outside:** store page, rating, download size, accidental taps|
|Players from one ad's days leave faster |**Not outside:** the ad promises something the first minute lacks|

Then recheck the outside list on the card, using the real dates. Don't guess directions: people expect holidays to raise ad prices, but Diwali week often lowers them in India (source in `benchmarks.md`).

## 6. Ads or no reason?

After 3 minutes of play, compare two shares:
- **After an ad:** `ad_shown` moments where the player left while the ad was open, or within 30 seconds of `ad_closed`. An `ad_shown` with no `ad_closed` or later play, then 30 minutes without the player, means they left with it open, unless the next launch reports a crash. Ignore `ad_revenue`: the network sends it, not the player. Report "during" and "after" separately.
- **After no ad:** `ad_not_ready` moments where the player left within 30 seconds. Under 30 of these: use `run_end`s with no ad.

"Left" means no `session_start` within 30 minutes, for both. So tapping an ad and coming back isn't leaving. Report taps separately.

**No `session_end` after the last event?** The ending is unconfirmed. Report how many there are, and leave them out of both shares.

- **At least 10 points higher after ads, with 30 or more of each:** suspect the ads.
- **Otherwise, or too few to tell:** treat it as no reason to return.

This is a clue, not proof. Players whose ads fail to load may have older phones or worse connections, and may leave for those reasons.

After each question or ad, also report the share who start another run, beside the share after free breaks.

**Fine on day one, gone the next.** Run the comparison above. If it points at ads, move the first ad 3 minutes later. If not, players lack a reason to return. Find what they already try to beat, finish or see next, and end each session on it. In a score chase, that might be an outline of your best run to race. Check it:
1. **Take it away.** If the game plays the same, it's bolted on.
2. **Listen.** Do strangers, unasked, talk about the game or the reward?
3. **Watch the first run back.** Do they push, or collect and leave?

**Reminders aren't the first fix.** A notification brings someone back to the same game they left. Repair the reason first; a reminder is a separate change, with its own permission.

## 7. Earnings

**When:** 8 days after ads stop, then again at 29 days using 28 days of earnings. **Worth** is per bought player: a low, a middle and a high. Compare it with the range from `cost()`.

**Ad earnings.** List what each tracked player earned in their first 7 days, zeros included. `ads_paid(that list, tracked background players, the same list for the no-ads week, bought players)`.
- We can't tell who came from an ad, so it takes out what background players probably earned, going by the no-ads week. With under 10 players in that week, it takes out the lowest earners, then the highest.
- The low and middle count untracked players as $0, but someone can refuse our tracking and still see ads. Add **untracked ad money** = (network total − all our `ad_revenue` − background) ÷ bought, for this country and the same dates. Background = that same gap per day in the no-ads week × days. Use the floor dates (below) for the low, the ceiling dates for the middle. The high assumes they earned the same; raise it only to match a larger middle. Network total below ours: add nothing, and find out why.
- Ad earnings are estimates until the network closes the month.

**Purchases.** Apple's sales reports list purchases whether or not the player shares data with us, so divide by **all** bought players. In Sales and Trends, choose the test country and UTC days, and use **proceeds**, which already leave out tax and Apple's commission ([Apple][met]). Refunds show as negative units ([Apple][ssr]); subtract them. The payment report has the final exchange rate ([Apple][utc]).

The report is a total by date, not by player. Two date ranges box in the answer:
- **Floor:** the first 7 days from the start of ads. Every bought player who paid in these dates was inside their own first 7 days. If your `purchase` events show more from tracked players inside their own first 7 days, use those instead.
- **Ceiling:** from the start of ads to 7 days after they stop. Every bought player's first 7 days fall inside these dates, along with a few later purchases.

`buys(floor, ceiling, background units, bought)`: each list holds (net units, proceeds per unit) for each product. Background units = purchases a day in the no-ads week × days in the ceiling. For a 28-day reading, change 7 to 28.

- **No sales report?** Use our `purchase` events, still divided by all bought players. That undercounts, so it can support a Yes but not a No.
- **A few big spenders?** One person buying five times looks like five buyers. Check `purchase` events or Apple's "paying users".

**Before the test,** `buyers(high cost, what you keep per purchase, bought players)` gives buyers to break even and buyers to prove it. Get the high cost from `cost(first spend, installs needed)`. Example: $49 for 375 gives $0.140; keeping $2.54 of a $2.99 purchase, 21 buyers (5.6%) break even and 28 (7.5%) prove it. A game at exactly 28 proves it half the time; at 33, about 4 times in 5. The floor dates miss some purchases, so in practice you need a few more.

**Both kinds?** Add low to low, middle to middle, high to high. Grade by whichever brings more money.

**Cautious worth** is the low end run with `z=.67`, about 3 chances in 4: `ads_paid(..., z=.67)[0]`, plus the floor's untracked ad money, or `buys(..., z=.67)[0]`.

**Only a total for ads, no list per player?** (Total − background) ÷ bought players is **earned**; low and high are unknown.

**What the comparison says:** low worth at or above high cost is a **Yes**. High worth below low cost is a **No**. Anything else is **not clear yet**, and the money table uses the middle.

You pay for players now and get paid later. Check that Dre can wait.

## 8. Does it match?

For earnings from elsewhere: past players, an earlier version, another game of ours.

**Must match, or it's Grade E, $0**
- [ ] iPhone, and the same country
- [ ] The same way of earning (ads, or purchases)
- [ ] The same game, or the same genre
- [ ] Money on a store, network or bank report, after commission, tax and refunds, in the cost's currency
- [ ] Every player counted, including those who earned nothing
- [ ] A stated number of days since install, 90 at most, and every player has had that long

**Can't tell?** Not a mismatch: name the amount as if it matched, "sign only after ____ is confirmed". Number of players unknown needs no confirming; it's Grade D.

**Then grade it** by the people it rests on. Count buyers; know only purchases? Halve them. Go down one grade, never below D, for **each** of these: players not bought on this channel; over 6 months old, or from before a change to ads or prices; no day-7 figure. Take nothing off the money.

**A different game of ours: Grade D at most,** however many players it had. If its number of players is unknown, or any difference above also applies, halve the amount once, to ⅛ × last spend, and stop there. This game's own evidence never goes below ¼.

**It stops matching** when this game's high worth at day 7 is below the evidence's day-7 figure, or our players have had as many days as it covers: use ours. Dre confirms in writing that the money can wait that long.

**No paid round yet, or its cost unknown?** There's no last spend to size a step from: find the invoice, or plan a first test.

**How often luck approves a game,** out of 100 (simulated: cost from 380 installs, ad earnings spread like example B's, no background):

|Grade: a break-even game's evidence |Loses 20% |Breaks even |Earns 1.5 × cost|
|---|---|---|---|
|A: 300 ad players |0 |3 |73|
|B: 100 buyers / 1,000 ad players |0 / 0 |27 / 26 |100 / 100|
|C: 30 buyers / 300 ad players |6 / 2 |34 / 32 |97 / 97|
|C: 10 buyers, cautious worth |4 |16 |66|
|D: 10 buyers / 100 ad players |17 / 12 |39 / 36 |86 / 87|
|D: 3 buyers |23 |38 |68|

Weaker evidence passes a bad game more often, so it risks less: after a $52 round, a game losing 20% loses $10.40 on a full B step, $2.60 on a D.

**These odds cover luck only, for evidence from this same game.** Another game's players could easily be worth half or double ours. Then a game losing 20% is approved about 1 time in 3 (simulated; the spread is our assumption), and more players don't lower that. Only this game's own earnings do.

## 9. Worked examples (all game numbers invented)

### A. One FIX, start to finish

**Card.** Hypercasual, India: M $0.195, T 35%, F 22%. First spend $49, cap $73, ceiling $219. No-ads week: 35 downloads (5 a day), 28 tracked (80%), 7 came back.

**Money.** Four days of ads brought 265 downloads, minus 5 × 4 = 20 background: 245 bought for $34. That's 130 short of 375, at $0.139 each, so Dre approved an $18 top-up and 4 more days before seeing day 1.

**Totals.** 8 days, $52, 420 downloads, 40 background, **380 bought**. Tracked: 332, of whom 40 × 80% = 32 are background.

- **Cost:** `cost(52, 380)` = $0.128-$0.146 (80% range), below $0.195: **cheap**. Background is 9.5% of downloads, so no doubling check.
- **Day 1:** 83 of 332 came back. `day1(83, 332, 32, 7, 28, 35, 22)`: 75 of 300 paid players, 71 to 78 allowing for background. `stay(75, 300)` = 20.4-30.2% (95% range), all below 35%: **leave**.
- **Benchmark check:** still leave at T 40, but Unclear at T 30. Write "This depends on the benchmark being right." The verdict stands.
- **Untracked:** 332 of 420 = 79% tracked. The 80 untracked bought players would need a 72.5% day 1 to reach 35% overall. The call holds.
- **Outside causes:** checked, none with a date and source. **Verdict: FIX.**

If 128 of the 332 had come back: 120 of 300, between 116 and 123. `stay(116, 300)` = 33.3-44.3%, above 22%. Both read **stay**, so **COMMIT**.

**Where they leave** (scaled to 300 for clarity; use your raw counts):

|Step |Players |Lost from the step before|
|---|---|---|
|`first_open` |300 ||
|`game_ready` |291 |3.0%|
|`first_input` |279 |4.1%|
|first `run_end` |218 |21.9%|
|second `run_start` |105 |**51.8%**|
|3 minutes played |88 |16.2%|

Steps 3 and 4 are 30 points apart, so take the larger. Two new players both sat through a 6-second score screen looking for the button.

"We think players leave at the second run because the score screen is slow and hides Play Again. We will put one Play Again button on screen as the run ends. We expect second-run starts to move from 48% to 65%." Next: build it, then Re-test on a new card. $167 is left under the ceiling, and the top-up is used.

**Then the Re-test.** 143 of 220 start a second run: `change(105, 218, 143, 220)` = +10.9 to +22.8 (80% range), better. Day 1 is 84 of 300: `change(75, 300, 84, 300)` = −1.6 to +7.6, can't tell. `stay(84, 300)` = 23.2-33.3%: the low end is above 22%, but the high end is below 35%. Both lines are met, so it's a **leave**, not a pass. **Keep the fix.** Use the second one on "Fine on day one, gone the next".

### B. What the same players earned

All 332 tracked players, first 7 days: 200 earned $0, 98 earned $0.04, 27 earned $0.10, 7 earned $0.60. Total $10.82. The top five brought $3.00, 28%. The no-ads week's 28 players averaged $0.017.

- With 32 background players taken out: `ads_paid()` = $0.021 / $0.027 / $0.042. Background moves the middle by a tenth of a cent, so it can't decide this.
- **Untracked ad money.** Floor dates: ($7.10 network − $6.20 ours − $0.07 background) ÷ 380 = $0.002. Ceiling dates: ($14.20 − $12.10 − $0.15) ÷ 380 = $0.005. **Worth: $0.023 / $0.032 / $0.042.**
- High worth $0.042 is below low cost $0.128: **No**, Grade E, $0.

### C. Money questions, answered

Same cost each time: $0.128-$0.146 (80% range, like every worth below), last spend $52, $0.137 a player. Assume a COMMIT, a match and enough loss limit left.

|Evidence |Grade |Sign up to |Stop line |Released|
|---|---|---|---|---|
|B's players, earning 8 times as much: $0.185 / $0.257 / $0.335, ad month closed |A |$104 |$0.185 |100 in 100|
|6 times as much: $0.139 / $0.193 / $0.251, 300 players |C |$26 |$0.193 |96|
|4 times as much: middle $0.129, below $0.146 |E |$0 | ||
|Purchases: 25 in the floor, 33 in the ceiling, 31 buyers, $2.54 kept: $0.118 / $0.214 / $0.270 |C |$26 |$0.214 |99|
|This game's last version, bought on Meta, 4,000 players: $0.277 by day 30, $0.03 by day 7. B's $0.042 keeps pace |B |$52 |$0.277 |100|
|Another game of ours, 240 players: $0.25 by day 30, $0.03 by day 7 |D |$13 |$0.250 |98|
|"We make $0.15 a player", from unknown numbers |D |$13, so $6.50 only |$0.150 |23|

With LOOKS PROMISING, NOT ENOUGH DATA or CHANGE THE AD, halve each amount, then check again that half of it buys 30 players. With **FIX** or CHANGE THE IDEA, each is $0 until a new round isn't a Leave.

**The second row, for Dre.** At worst, all $26. If they earn half of the low end: $26 × (1 − ½ × 0.139 ÷ 0.193) = about $17. To raise the grade, read these same players at day 28, which is free.

**After the first half:** $13 bought 95 players. `cost(13, 95)` = $0.121-$0.158, under $0.193: Dre releases the other $13. Had it bought 70, the high end would be $0.219: stop, $0. The best guess, $0.186, is below the line: "price not proven".

### D. A half-documented test

"Puzzle game, iPhone, Mexico. Spent $60, got 70 installs, about 40% came back. Can I put in $200?"

- No card: PROMISING at most. No iOS puzzle price for Mexico: no cost line, so cost is **Unclear**. No background known, so say $0.86 a player flatters the cost.
- 40% of 70 = 28, calculated from a percentage. `stay(28, 70)` = 29.3-51.7% (95% range). T is 30%, our judgment, and F is 22%. The low end passes, but under 100 players can't be a Stay: **Unclear**.
- **NOT ENOUGH DATA.** The $60 counts toward the ceiling.
- **The $200:** high cost is $1.012 (`cost(60, 70)`), and nobody has said what players earn. "Not yet: $0 today. Export the earnings from the ad network and App Store, which is free. If they beat $1.01 a player, you could sign for up to $7.50 (Grade D, halved because it isn't a COMMIT). That buys about 9 players, too few to show what they cost or earn, so I'd hold it and price one carded round instead."

[met]: https://developer.apple.com/help/app-store-connect-analytics/reference/metrics-definitions/
[ssr]: https://developer.apple.com/help/app-store-connect/reference/reporting/summary-sales-report/
[utc]: https://developer.apple.com/help/app-store-connect/measure-app-performance/differences-in-reporting-tools/
[att]: https://developer.apple.com/app-store/user-privacy-and-data-use/
[skan]: https://developer.apple.com/documentation/storekit/configuring-an-advertised-app
[msdk]: https://developers.facebook.com/docs/app-events/getting-started-app-events-ios
[mate]: https://developers.facebook.com/documentation/app-events/guides/advertising-tracking-enabled
[admobdata]: https://developers.google.com/admob/ios/privacy/data-disclosure
[admobid]: https://developers.google.com/admob/ios/privacy/strategies
[admobppt]: https://developers.google.com/admob/ios/targeting
[bg]: https://developer.apple.com/documentation/uikit/extending-your-app-s-background-execution-time
[mcode]: https://github.com/facebook/facebook-ios-sdk/blob/main/FBSDKCoreKit/FBSDKCoreKit/include/FBSDKAppEvents.h
