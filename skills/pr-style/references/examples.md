# Example PR bodies

Learn the shape and voice, not the domain. Both examples are made up.

---

## Example: a feature with recordings

````markdown
Title: Let players undo the last move on the board

## What this changes

Before this PR, a wrong tap on the board could only be fixed by clearing the cell by hand. Now there is an **Undo** button under the board:

1. Tap Undo: the last placement comes off the board and the cell shows what was there before.
2. Undo works up to 20 moves back. After that the button greys out.
3. Starting a new puzzle clears the history.

## Recordings

| iPhone 17 | iPad Pro 13" |
| --- | --- |
| <img src="https://raw.githubusercontent.com/<owner>/<repo>/pr-assets-undo/iphone.gif" width="300"> | <img src="https://raw.githubusercontent.com/<owner>/<repo>/pr-assets-undo/ipad.gif" width="380"> |

## Code

- `BoardModel` keeps a 20-entry move stack. `undo()` pops one entry and restores the cell.
- The button reads `canUndo` from the model, so it never shows enabled with an empty stack.
- VoiceOver reads "Undo, removes the last move".

## Verified

- `xcodebuild test -scheme App -destination 'platform=iOS Simulator,name=iPhone 17'`: 212/212 pass, including 6 new undo tests (empty stack, 20-move cap, new puzzle clears).
- Checked by hand on iPhone 17 and iPad Pro 13" simulators, light and dark, largest Dynamic Type size.
- **Not verified:** a physical device.

Please try one puzzle on your phone from TestFlight build 42 and tell me if Undo feels too easy to hit by mistake.
````

---

## Example: a fix with evidence

````markdown
Title: Stop the paywall from showing to people who already paid

## What this changes

People who bought the full game on another device saw the paywall on first launch until they tapped Restore. Now the app checks `Transaction.currentEntitlements` at launch, so they go straight in.

## Cause

The entitlement check ran only after a purchase, never at launch. A fresh install had no cached state, so it assumed "not paid".

## Verified

- New test `testEntitlementAtLaunch` fails on `main` and passes here.
- StoreKit test configuration: bought on simulator A, fresh install on simulator B, no paywall shown.
- **Not verified:** a real sandbox account across two devices.

Please install TestFlight build 43 on a second device signed in to the same sandbox account and confirm the paywall stays away.
````
