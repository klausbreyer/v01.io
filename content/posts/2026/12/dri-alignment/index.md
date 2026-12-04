---
title: "DRI - No Approvals != No Alignment"
date: 2026-12-04
categories: ["Process"]
image: preview.png
linkedin: |
  After my code.talks post on DRI teams, Armine Avagyan asked me the obvious question for her Oxford research: what stops someone from making weird decisions if they are on their own?

  So I wrote a follow-up: no approvals != no alignment, and how we get there.

  Armine is still interviewing leaders for the next week or so at companies where software is core to how they create value, either as the product itself or as what drives revenue and operations. If that is you, reach out to her. In return, she shares what all the other teams are trying, what works, and what fails.

  Link to the post in the comments.
---

This week, [Armine Avagyan](https://www.linkedin.com/in/ACoAAA1L5kcB9k_RJbzX-YK3pvpLHy2FfyYOn00) interviewed me for 40 minutes for her University of Oxford research paper on how AI changes organizational design. She had read my [code.talks slides]({{< relref "/posts/2026/11/codetalks/" >}}) and the write-up [How We Work Now: Replace Consensus With Context]({{< relref "/posts/2026/11/ai-is-breaking-down-silos/" >}}), and went straight for the obvious gap.

If every problem has one directly responsible individual (DRI) and zero approvals, what stops someone from making weird decisions alone?

![Approvals vs alignment without approvals: clear priorities, one DRI owning the how, and early conversations, direct feedback, and self-verification instead of sign-off gates](preview.png)

In Amsterdam's [Alexanderplein experiment](https://bikecity.amsterdam.nl/en/experiment-traffic-lights-disabled-and-gone-2/), the city switched off the traffic lights and people started looking each other in the eye. (Thanks to [Sander Hoogendoorn](https://www.linkedin.com/in/aahoogendoorn/) for the inspiration.)

Removing approvals works the same way. It does not mean removing alignment. You move alignment out of sign-off gates.

## Priorities Stay Top-Down

Every Monday, our trifecta (PM, designer, tech lead, and I) decides by consensus what we work on next and who picks up what.

DRIs own how they solve the problem, not which problem comes next. That boundary keeps autonomy from turning into random roadmaps.

## Talk Early, Kill the Retros

We have no formal alignment process. Product and engineering at [myo](https://myo.de) is seven people. At that size, we align by talking.

I rejoined the dailies. I had stopped attending when they were PR and review status updates. Now I join to ask guiding questions.

Recently, a junior DRI took on a complex project, built a prototype, and spotted extra things he could build outside the original framing. Right after the daily, we jumped straight into his prototype to talk through scope, next steps, and who to pull in. He kept full ownership. We kept the scope from drifting.

We kept three meetings:

- **Daily plus blocked office hours (11:15 to 12:00).** Nobody books meetings in that window, so we solve whatever surfaces in the daily right away.
- **Weekly Lean Coffee.** Open agenda, eight minutes per topic with a four-minute extension. DRIs also use slots for walkthroughs to get direct feedback across product, design, and scope.
- **Regular 1:1s.** I run them with my direct reports; our tech lead runs them with the engineers.

What I killed: **retrospectives.** Retros belong to low-trust teams that wait two weeks to say what is broken. I want my team to speak up right away. The other formats are enough for that, especially if you run your 1:1s thoroughly.

## Next Step: Verify Humans Like Agents

Right now, this still leans too much on me sitting in the daily and asking the right questions.

When you give an agent more responsibility, you give it tools to verify itself. I want to try the same pattern with humans.

We already wrote our DRI expectations on a Confluence page: driving decisions, keeping the company informed, verifying before merging. My CTO coach [Stephan Schmidt](https://www.linkedin.com/in/stephanjschmidt/) gave me the idea for the next step: an agent skill where anyone on the team can ask *"Am I a good DRI?"* and let the agent check their traces across Slack, Linear, and code. If it works, that self-check belongs inside our formal reviews.

Switching off the traffic lights only works if people keep looking each other in the eye.

---

For her Oxford paper, Armine Avagyan is still interviewing leaders at companies where software is core to how they create value, either as the product itself or as what drives revenue and operations (teams of 5+, whether AI changed a lot or just a little). In return, she shares the collective learnings from all interviews: what other teams are trying, what works, and what fails. If you want to add your perspective, [reach out to her on LinkedIn](https://www.linkedin.com/in/ACoAAA1L5kcB9k_RJbzX-YK3pvpLHy2FfyYOn00).
