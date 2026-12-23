# Skeletons

Replace `<…>`. Drop sections that don't apply. Keep the order.

## A — feature / UI change

```markdown
## What this changes

<Follow-up to #N.> Before this PR, <what the user saw>. Now <what they see>:

1. <user step>
2. <user step>
3. <user step>

| <Thing on screen> | <When / what it means> |
| --- | --- |
| <row> | <row> |

<What happens on failure, with a real example message.>

## Recordings

<How these were made: real app / fixtures / stubbed backend with realistic delays.>

| <Case 1: what happens> | <Case 2: what happens> |
| --- | --- |
| <img src="<url>/1-<case>.gif" width="380"> | <img src="<url>/2-<case>.gif" width="380"> |

## Safety

- **<Who can do what>:** <fact>.
- **<What is stored>:** <fact>. <Test that checks it.>
- **<What happens if X is down>:** <fact>.

## Verified

- `<command>`: <n>/<n> pass, including <the new cases>.
- `<command>`: pass.
- **Not verified yet:** <what, and what it needs>.

## @<reviewer> — what you need to do

1. **<First action, in bold>.** <Why order matters.>
2. Merge and deploy <service>. <Env vars, or "No new env vars.">
3. <Optional step.>

After the deploy, <who> will <live check, with expected result>.
```

## B — fix proven with evidence

```markdown
## Why

<What failed, with the real number: "declined as `X` after 2094 ms">. <Root cause in one sentence.>

<Smaller bugs found in the same run, as bullets.>

## What changed

1. **<Change>** (`<file>`, `<function>`). <Scope: "No check was removed.">
   - <metric>: <before> → **<after>**.
2. **<Change>** (`<file>`). <Why this approach over the obvious one.>

## Live on <env> (<setup>)

| # | <Condition> | Before (main) | With <sha> |
|---|---|---|---|
| 1 | <case> | **failed**, <n> ms | **passed**, <n> ms |

## Tests

- <Suite>: <n> pass, <n> ignored.
- New tests: <list>.
- The new tests fail on the old code. <How you checked.>

## Still to check live

<The one path not yet proven, and how to prove it.>

## @<reviewer> — what you need to do

1. Review <path> in `<file>` (`<function>`). <What did NOT change, so they can skip it.>
2. Merge. After the deploy we <check>.
```

## C — small incident fix

```markdown
## What happened

<After #N, X failed with `<error>`.>

- **Cause:** <plain explanation, with the address/value/file>.
- **No <damage>:** <e.g. "spent 0, no receipts">.
- **Already fixed for your run:** <manual action taken, with link>.

## This PR

`<function>` now <behavior>. If <condition>, it returns:

```json
{ "<key>": "<value>" }
```

- Covers <cases>.
- If <dependency> fails, <fallback — "the payment continues as before">.
- Test added. `<suite>`: <n>/<n> pass.

## @<reviewer> — what you need to do

1. **<Retry / unblock action now>.** Expected: <exact result>.
2. Review and merge. Then redeploy <service>.
3. Optional: <follow-up idea>. Say if you want that as a separate PR.
```

## D — fixes from a review

```markdown
<Stacked on #N — merge #N first.> Fixes the <n> findings from the review of #N.

## What was wrong
- **F1** <user-visible symptom>.
- **F2** <symptom>.

## What changed, and the test that now guards it
| ID | Change | Test |
|---|---|---|
| F1 | <change, with file/function> | `<test name>` |

## Screenshots (<how captured>)
**F1: <scenario>**
| Before | After |
|---|---|
| ![](<url>/before/<f>.png) | ![](<url>/after/<f>.png) |

## Test results
- `<command>`: **<n>/<n> pass**. The new tests fail on #N's head (<sha>).

## @<reviewer> — what you need to do
1. <…>
```

## Heading menu

| Slot | Options |
|---|---|
| Opening | What this changes · What this adds · Why · What happened · What was wrong |
| Change | What changed · This PR · The change · What changed, and the test that now guards it |
| Media | Recordings · Screenshots (<how captured>) · Before → after |
| Safety | Safety · Security notes · Why a retry is safe |
| Proof | Verified · Tests · Test results · Live on <env> |
| Limits | Not verified yet (line) · Still open · Not in this PR · Still to check live · What's live, sandbox or simulated · Known limits |
| Close | @<reviewer> — what you need to do · Before merging |
