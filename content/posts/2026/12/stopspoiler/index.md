---
title: "StopSpoiler, an iPhone app that blocks sports news until you watch"
date: 2026-12-05
categories: ["Shipped"]
image: preview.png
linkedin: |
  I rarely have time to watch Formula 1 live. Worse: I reach for my phone out of habit and cycle through the same news sites before my brain catches up. Race ruined.

  So I built StopSpoiler, a small iPhone app that stops me from spoiling myself. Pick your sports. Once a session starts, Safari blocks the listed sites (and Screen Time can shield individual apps you pick). The lock stays on until you have watched and tap Release.

  The event schedules and blocklists are plain JSON files on GitHub, loaded straight by the app. I maintain a list for Formula 1, and there is one for the Bundesliga too. Anyone can open a pull request to add another sport.

  100% open source, native Swift, no backend, no tracking.

  Source and sport lists: https://github.com/klausbreyer/stopspoiler
  The long version: https://www.v01.io/posts/2026/12/stopspoiler/
  The German version: https://www.v01.io/de/posts/2026/12/stopspoiler/
---

I rarely have time to watch Formula 1 live. On race weekends, I usually catch up hours later, or on Sunday evening.

The problem is my own muscle memory. I pick up my phone in a quiet minute and run through my usual loop of news sites without thinking. Two taps later, I know who won the race.

So I built a small iPhone app to get in my own way. It is called [StopSpoiler](https://github.com/klausbreyer/stopspoiler), and it is open source.

![StopSpoiler timeline with an active Formula 1 lock, plus the Formula 1 and Bundesliga lists](screens.png)

## What it does

Pick the sports you follow and let the schedule do the work.

- **Locks when the session starts:** as soon as a qualifying or race begins, StopSpoiler blocks the listed websites through its Safari Content Blocker.
- **Optional app shields:** through iOS Screen Time, you can pick individual apps per sport, such as a news or social app.
- **Stays locked until you say so:** sessions do not unlock on a timer. They stay locked until you finish watching and tap Release. If two active sessions share a website or app, it stays locked until you release both.
- **Stays on your phone:** your app selection, active locks, and releases never leave the device. No account, no server, no tracking.

## Open lists on GitHub

I did not want a backend or a private database for schedules. Every sport is a plain JSON file in the repository, with its blocked domains and event start times.

- **Formula 1:** I maintain this list myself, with Grand Prix qualifying and races (`sky.de`, `the-race.com`).
- **Bundesliga:** confirmed match kick-offs (`sky.de`, `kicker.de`).

The app fetches `Catalog/index.json` and each sport file straight from GitHub. Pull down on the timeline to refresh. If you are offline on first launch, the bundled lists cover you.

Want MotoGP or the Champions League? Fork the repository, add a JSON file under `Catalog/sports/`, register its ID in `Catalog/index.json`, and open a pull request.

## Try it

The code and sport lists live at [github.com/klausbreyer/stopspoiler](https://github.com/klausbreyer/stopspoiler) under the MIT license. Clone the repository, open `StopSpoiler.xcodeproj` in Xcode, and run it on any iPhone with iOS 17 or newer.

Which sport do you keep accidentally spoiling for yourself?
