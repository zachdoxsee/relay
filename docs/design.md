# Relay

## Why
Some people run up to four Claude accounts on one Mac and work with other people. Relay lets them oversee all of it from one place: each account's window, how much of its usage limit is used, how long its current task has left, and a way to hand work between their own accounts, to other people, and to a specific account of theirs.

## What it is
Relay is the bundle: one repo, one installer. Inside it, three features that each keep their own name and install alone:
- **Akimbo**: several Claude accounts side by side, and the overview that watches them.
- **Pass**: hand work to another account or person and get it back.
- **ETA**: realistic time estimates (was build-estimates).

## Approaches (bundle)
1. Relay repo with one script that runs each feature's own installer (picked). Each stays standalone.
2. Merge all three into one repo. Simpler to ship, but nothing installs alone.

## Akimbo look
- Dark frosted glass (the Mac's own blur, tinted darker), inspired by Raycast, Apple and Vercel. White Akimbo mark and "akimbo" wordmark at the top left. Nothing top right.
- Big live windows. 1 fills the window, 2 sit side by side, 3 go 2 on top and 1 below, 4 go 2 by 2. Drag a window onto another to swap places. A layout button switches 3 or 4 to a single row. A faint hairline edge that brightens on hover. No glow, no bounce.
- Under each window one quiet row in the system font: a dot in the account's color, the name in white, time left, 5h and week bars, and "Pass →".
- Hold ⌥ after Tab for the switcher: every account in the same layout on a glass panel. The pick gets a soft filled highlight; numbers show as small key labels. Letting go of ⌥ switches.
- Dragging a card only moves it: no screenshot ghost, nothing selectable.

## Data (all local)
- A tiny Akimbo plugin in every Claude Code session writes `~/Library/Application Support/Akimbo/.live/<pid>.json` from `session.measure`: the 5h and week percentages and reset times. The overview maps the pid to its account by the app's data folder (or CLAUDE_CONFIG_DIR for Akimbo terminals) and shows the newest reading per account.
- ETA writes `.live/<pid>.eta.json` (minutes, task, when) each time it gives an estimate. The overview counts it down; it goes away when the time is past or the session ends.

## Pass
- Pairing also shares each side's account names, so "pass this to Sam's Work" goes to that account on Sam's Mac.
- The overview's Pass → lists your other accounts, your people and their accounts. Picking one asks the most recent session in that account to make the pass ("pass this to X"); Send stays a button press in that session.
