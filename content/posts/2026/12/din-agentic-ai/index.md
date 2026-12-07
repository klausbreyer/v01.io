---
title: "DIN Agentic AI Standardization - Stop Building Agents Into Products!"
date: 2026-12-04
categories: ["Speaking"]
image: preview.jpg
linkedin: |
  I had the honor of representing the startup view at a DIN workshop on standardizing agentic AI.

  My view, or better, the problem: every SaaS tool is building its own agent right now. Each one stops at the border of its platform, and every one competes with Claude and ChatGPT. With a small budget, you lose.

  I brought one appeal to enterprises present and authorities alike: build good MCP servers, not agents. Let users bring their own agent.

  Yes, we also need to build better agents in the EU, but that is a separate topic. Not for this room.

  What we really need from standards bodies is not another protocol, but compliance standards like ISO 27001 or PCI DSS in banking that tell our customers: it is safe here, our agents are compliant. That does not exist yet.

  Post and slides in the comments.
---

I spoke at a DIN workshop on standardizing agentic AI, bringing the startup view.

![DIN headquarters in Berlin](din-flags.jpg)

My point: stop building agents into your product. Build a good MCP server instead.

## The Problem Sits Between the Systems

Every SaaS tool is shipping its own agent right now. Each one stops at the border of its platform.

![The problem sits between the systems: CRM, CMS and Shop each have their own disconnected agent, with a human approving between them](din-03-between-systems.png)

The real work sits between systems, so a human copies data, pastes screenshots, and clicks approve at every border. Ten agents, ten approvals, zero overview.

Worse: your product agent competes directly with Claude and ChatGPT. Users already have a generalist agent that knows them, their company, and their other tools. On a small innovation budget, you lose that fight.

Teams that built custom agents say the same:

- **PostHog**, after two years on their own agent (Ian Vanagas, March 2026): "If we were restarting today, we would have skipped building a custom harness and made MCP the canonical interface."
- **David Heinemeier Hansson** at 37signals (*REWORK Podcast*, March 2026): "This is going to be table stakes that your application is agent accessible." Instead of shipping in-app agents, 37signals gave customers a CLI and skills.

## Two Jobs, Two Owners

MCP became the standard within a year, without a committee. One clear idea from a major player, and the market adopted it.

![Agent and MCP Server: the agent belongs to the user and knows the person; the MCP server belongs to the system and knows data and rules](din-07-two-jobs-two-owners.png)

The split is simple:

- **The agent** belongs to the user. It holds personal context, company context, and access to every other tool.
- **The MCP server** belongs to the system. It exposes data, rules, and business logic.

That makes the agent replaceable. Whether I use Claude, ChatGPT, or a local model, my context stays with me. You can debate whether so much context should sit with Claude or ChatGPT. Sadly, what wins is what works best for users, not what offers the best privacy.

## Why We Built No Agent at myo

At [myo](https://myo.de), our second product [formfix](https://myo-formfix.de) helps relatives file the *Hilfe zur Pflege* application, a bureaucratic paper monster. Investors have asked for over a year when we will build an agent.

We decided against it. Our typical user is around 60, and agents have not reached that group yet. So we put AI inside a visual UI: upload all documents at once, AI sorts them into the right fields and checks completeness. A chatbot is worse than a good screen.

One user already did the entire application with Claude, without us. That person would have been better off calling us via MCP, because we know the rules of the local social welfare offices (*Sozialämter*). Our architecture is ready for an MCP server when it moves to the top of our list.

## Every Public Authority Needs an MCP Server

![Every public authority needs an MCP server: a user and their agent talk through MCP to Authority A, Authority B and Authority C](din-10-public-authority.png)

Yes, many German authorities cannot even accept digital uploads yet. Still, public authorities building their own agents waste money and time. A good MCP server gets us there faster.

If that makes formfix obsolete one day, fine. Nursing homes have bigger problems (like liquidity), or we connect to authorities over MCP.

## Standardize the Interface, Not the Agent

Agents change every few months. Standardize the seam between systems instead:

- **Access:** what a human can do in a product, an agent can do too.
- **Identity:** on whose behalf does the agent act, and with which rights?
- **Approval:** who approved what, traceable across system borders?

![Build good MCP servers. Not agents. And if you build an agent, compete with Claude or ChatGPT.](din-11-build-mcp-servers.png)

If you still build an agent, ask yourself honestly: would you use your product's agent, or go straight back to Claude or ChatGPT?

## What We Really Need: Standards Customers Can Trust

If I could ask a standards body like DIN for one thing, it is not another technical protocol. The market solves protocols faster than any committee.

What we need are standards companies can follow to show their customers that everything is in order.

Think about banking compliance. A banking standard does not define an encryption algorithm in detail. It requires you to encrypt according to recognized standards. Customers do not have to audit every technical detail themselves. The standard carries the trust.

We need the same for agentic AI. Something that tells our customers: it is safe here, our agents are compliant.

Right now, that standard does not exist. That is the gap worth filling.

## Photos

{{< gallery folder="photos" >}}

See all photos from the workshop on [LinkedIn](https://www.linkedin.com/posts/physicalai-agenticai-ai-ugcPost-7535715415763705856-3wWA/).

## Slides

{{< pdf src="2026-din-agentic-ai.pdf" >}}

[Download Slides](2026-din-agentic-ai.pdf)
