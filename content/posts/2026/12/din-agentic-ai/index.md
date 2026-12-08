---
title: "DIN Agentic AI Standardization - Stop Building Agents Into Products!"
date: 2026-12-04
categories: ["Speaking"]
image: preview.jpg
linkedin: |
  I had the honor of representing the startup view at a DIN workshop on standardizing agentic AI.

  My pitch to the enterprises and public authorities in the room: stop building agents into your products. Build good MCP servers instead, and let users bring their own agent.

  We already have good technical standards for that. MCP became the de facto standard in less than a year without a committee.

  What we really need from standards bodies like DIN is not another protocol. When a tool like ours ships an MCP server, we need clear criteria we can promise so customers know connecting an agent is safe, just like ISO 27001 or PCI DSS carry trust today. That does not exist yet.

  Post and slides in the comments.
---

I spoke at a DIN workshop in Berlin on standardizing agentic AI, bringing the startup view.

![DIN headquarters in Berlin](din-flags.jpg)

My pitch was simple: stop building agents into your product. Build a good MCP server instead, and let users bring their own agent.

We already have good technical standards for that. What we lack is a way for a tool with an MCP server to promise customers that connecting an agent is safe.

## Build MCP Servers, Not Agents

Every SaaS tool is shipping its own agent right now. Each one stops at the border of its platform, while the real work sits between systems. Worse, a product agent competes straight with Claude and ChatGPT, which already know the user, their company, and their other tools. On a small budget, you lose that fight.

The split is simple: the agent belongs to the user, the MCP server belongs to the system. At [myo](https://myo.de), we chose not to build an agent for [formfix](https://myo-formfix.de). We put AI inside a visual UI and kept the architecture ready for MCP. The same logic holds for enterprises and German public authorities: build a clean interface, not another siloed agent.

![Build good MCP servers. Not agents. And if you build an agent, compete with Claude or ChatGPT.](din-11-build-mcp-servers.png)

## We Already Have Good Technical Standards

When people hear "standardization" and "AI", they often think of a new technical protocol. I do not think we need one.

MCP became the de facto standard in less than a year without a committee. OAuth, OpenAPI, and modern encryption already exist. Protocols move fast, and the market solves them faster than any working group.

Companies do not hold back on agents because a technical spec is missing.

## What We Need: Criteria Customers Can Trust

Look at what happens the day we ship an MCP server at myo.

Our customers in nursing homes will not audit our OAuth scopes, our permission model, or our server code. They want to know one thing: can we trust this connection with sensitive data?

That is where a standards body like DIN can actually help. Skip the wire protocol. Define the criteria a tool promises when it offers an MCP server:

- **Access:** the agent can do what the user can do, and nothing more.
- **Identity:** every call shows who the agent acts for and with which rights.
- **Approval:** sensitive actions require explicit approval and stay traceable across system borders.

ISO 27001 and PCI DSS work this way. They do not invent a new encryption algorithm. They require you to use recognized practices and prove it. Customers do not have to inspect every technical detail themselves. The standard carries the trust.

Right now, a software company shipping an MCP server has no standard it can point to and say: we meet these criteria, you can trust us here.

We already have the technical standards. What is missing is a trust standard for tools that open up to agents.

## Photos

{{< gallery folder="photos" >}}

See all photos from the workshop on [LinkedIn](https://www.linkedin.com/posts/physicalai-agenticai-ai-ugcPost-7535715415763705856-3wWA/).

## Slides

{{< pdf src="2026-din-agentic-ai.pdf" >}}

[Download Slides](2026-din-agentic-ai.pdf)
