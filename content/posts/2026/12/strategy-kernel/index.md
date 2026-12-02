---
title: "/strategy-kernel: A Sparring Partner After Rumelt and Larson"
date: 2026-12-02
categories: ["Strategy"]
image: preview.png
linkedin: |
  When I write a strategy, I do not want an LLM to jump straight to slides or validation. I want someone to challenge my thinking, point out the uncomfortable facts I leave out, and ask what breaks if we follow a policy.

  So I built strategy-kernel. It turns an agent into a sparring partner based on Richard Rumelt (diagnosis, crux, guiding policy, coherent action) and Will Larson (policy types, policy tests, operations).

  On steroids: in an agent that knows your product (codebase) and can query real numbers (Metabase), so the diagnosis starts with facts instead of gut feeling.

  Try it in review mode on your current strategy and see which policies survive. :)

  Link in the comments.
social: https://lnkd.in/p/dqujCGgA
---

Writing a good strategy alone is hard. Asking an LLM to write one for you usually makes it worse: lofty goals disguised as decisions, policies nobody would disagree with, invented numbers, and zero pushback.

What I want is a sparring partner. Someone who asks whether I even need a strategy, stops me from sneaking solutions into the diagnosis, and tells me when a policy decides nothing.

So I turned how I work on strategies into an open-source agent skill: [strategy-kernel](https://github.com/klausbreyer/strategy-kernel). It builds on Richard Rumelt ([Good Strategy Bad Strategy]({{< relref "/posts/2017/01/good-strategy-bad-strategy/" >}}) and [The Crux]({{< relref "/posts/2023/01/crux/" >}})) and Will Larson ([Crafting Engineering Strategy](https://craftingengstrategy.com/)).

![](preview.png)

## What it does

The skill steers you through the thinking with questions and challenges weak answers. It runs in three modes: write a new strategy, review an existing one, or write a new version when the situation changes.

- **Checks if you need a strategy at all.** Writing nothing is a valid outcome.
- **Reads before it asks.** If your notes, metrics, or older strategies answer a question, the agent reads them first.
- **Keeps solutions out of the diagnosis.** When you drift into solutions, it parks them and brings you back to the facts.
- **Tests every decision.** It decides on purpose whether you need a crux, and tests each guiding policy: Is the opposite defensible? Does it cost something? Would it have decided your last three real decisions?

## What the output looks like

A finished strategy has five parts: Diagnosis, Crux, Guiding Policy, Operations, and Coherent Actions (in Rumelt's narrative order or Larson's reading order, with policies at the top).

Instead of vague statements, it pushes you to write lines that decide things. A few stripped-down examples from an automation strategy I wrote with it:

> **Diagnosis:** Far more new cases came in last month than went out. Turnaround time grew from X weeks to Y weeks, with most of the wait sitting in manual back-and-forth.

> **Crux:** The ops team needs help today. The real fix makes most of that help obsolete. The hard part is the order: we cannot build it all at once.

> **Guiding policy (Direction):** We build for the end user, not for internal ops. First question for every project: how would we approach this if there were no ops team?

> **Guiding policy (Allocation):** 50 / 30 / 20 across three buckets, and no further initiatives.

> **What we accept:** For some time, the team keeps using uncomfortable tools in steps we will soon remove. **What we never accept:** privacy or security violations.

> **Ripcord:** If by the end of Q1 zero cases arrive complete without manual back-and-forth, we reopen the strategy.

> **Coherent action:** Cluster every open idea against the new priorities to check whether the priorities hold. Owner: Product Manager. Done when: every open opportunity either maps to one priority or is marked as out.

## On steroids: real numbers

The skill works on its own as a pure interview. It gets much stronger in an agent that already has access to your product context and live data.

In our setup, we pair `strategy-kernel` with an internal skill that knows our product and queries our numbers from Metabase. Instead of guessing where the bottleneck sits, the diagnosis starts with real baselines, and the agent tests your assumptions against them.

## What it is not

It does not write a strategy for you, and it never invents facts, numbers, or decisions. Open points stay marked as open.

There is no app, no backend, and no slide template. The whole thing is two Markdown files: `SKILL.md` and `references/house-style.md`.

## Try it

For Claude, download [strategy-kernel.zip](https://github.com/klausbreyer/strategy-kernel/releases/latest/download/strategy-kernel.zip) from the latest release and upload it in Claude's Skills settings.

With [skills.sh](https://skills.sh):

```sh
npx skills add klausbreyer/strategy-kernel
```

Or copy `skills/strategy-kernel` into your agent's skills directory.

The fastest way to test it is review mode: hand it your current strategy and see which policies survive. The code is at [github.com/klausbreyer/strategy-kernel](https://github.com/klausbreyer/strategy-kernel).
