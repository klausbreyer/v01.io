---
title: "clickclickbook, a free photo book tool for any print shop"
date: 2026-12-06
categories: ["Shipped"]
image: preview.jpg
linkedin: |
  Another side project from me: clickclickbook.

  For about 10 years I have been in charge of our photo books. At some point I started sending PDFs to a real print shop (WIRmachenDRUCK) instead of using tools from Apple or CEWE. It is cheaper and gives you more freedom.

  Of course I always had software generate the PDFs. At first that was Google Photos pulled straight into React, over the years a version in Hugo, then Elixir, and so on. In practice I spent roughly as much time on my automation as a normal photo book would have taken. This year I put ten years of learnings together with agents into a SaaS version that others can use too.

  It is called clickclickbook. I have already made two photo books with it, and for my workflow it fits. It makes putting photo books together fast.

  Import whole folders of photos
  Group by day (travel diary) or by month (yearbook)
  Let a vision model propose how to group the photos onto pages
  Tweak, adjust, and generate a proper (!) CMYK PDF

  I am just putting it out there, give it a try. I have no plans to charge for it right now. If it actually gets used a lot, I might charge for hosting and AI later. Most side projects do not fail because of costs, they die unused ;) At least mine do. So here it is.

  Hosting and AI are on me. Your data goes to Hetzner (Postgres), Bunny (hosting + S3), and OpenRouter (AI).

  Attached is a short promo video (made by Gemini Neon).

  Try it: https://www.clickclickbook.com
  The long version: https://www.v01.io/posts/2026/12/clickclickbook/
social: https://lnkd.in/p/dBGyt3xG
---

For about ten years I have been in charge of our photo books. At some point I started sending PDFs to a real print shop (like WIRmachenDRUCK) instead of using tools from Apple or CEWE. It is cheaper and gives you more freedom.

I used my own software to generate those PDFs: first Google Photos pulled straight into React, later Hugo, then Elixir. Over the years I spent roughly as much time on my automation as a normal photo book would have taken.

This year I put ten years of learnings into a SaaS version with agents, so others can use it too: [clickclickbook](https://www.clickclickbook.com/). I have already made two photo books with it, and for my workflow it fits.

![Our shelf of printed photo books from 2020 to 2026](preview.jpg)

## My workflow

Enter your email address to get a link and password, with no account and no app to install. The screenshots show our [Mexico trip]({{< relref "/posts/2026/08/mexico/" >}}).

- **Import whole folders of photos.** Upload up to 5 GB of originals with EXIF data intact. Friends add their own photos from their phone via QR code.

![The Upload view with 130 photos from our Mexico trip](upload.webp)

- **Group by day or by month.** Photos stay chronological by capture time, split into a travel diary (by day), a yearbook (by month), or free chapters.

![The Chapters view splitting the photos into one chapter per day](chapters.webp)

- **Let a vision model propose the pages, then tweak.** A vision model groups photos onto pages without deleting or reordering anything. Swap templates, frame crops, style the cover, and edit live with family or friends.

![The Design view with the layout proposal and the template picker](design.webp)

- **Generate a proper (!) CMYK PDF.** Book and cover come out separately as CMYK (`PDF/X-1a:2001`) and RGB in A4 landscape, with bleed, spine width, and preflight checks built in. (I ran my [UI hillclimb]({{< relref "/posts/2026/11/ai-ui-hillclimb/" >}}) on this screen too.)

![The Print view with preflight checks, CMYK and RGB downloads, and print specs](print.webp)

## What it is not

There are no accounts, no subscriptions, and no print-shop lock-in. There is no clipart, no stickers, and no mobile editor. You get one format (A4 landscape), Lato for text, and a small set of templates that hold up in print.

Albums stay online for 100 days. You can extend them for free or delete them anytime.

## Cost, stack, and data

I have no plans to charge for it right now. If it actually gets used a lot, I might charge for hosting and AI later. Most side projects do not fail because of costs, they die unused ;) At least mine do.

Until then, hosting and AI are on me. The app runs on Elixir, Phoenix LiveView, and Oban. Your data goes to Hetzner (Postgres), Bunny (hosting and S3 storage), and OpenRouter (the vision model, with a local fallback if it is down).

## Try it

Head to [www.clickclickbook.com](https://www.clickclickbook.com/) or jump straight into [make.clickclickbook.com](https://make.clickclickbook.com/). Here is the 42-second promo video (made by Gemini Neon):

{{< video src="promo.mp4" poster="promo-poster.webp" width="1920" height="1080" alt="clickclickbook 42-second promo video" >}}

How do you make your photo books, and which print shop do you use?
