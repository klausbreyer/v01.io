---
title: "clickclickbook, a free photo book tool for any print shop"
date: 2026-12-06
categories: ["Shipped"]
image: preview.jpg
linkedin: |
  I have been making photo books for 10 years. One for every trip, one for every year.

  At some point I stopped using consumer tools like CEWE. They are too expensive: you pay for their software on every single copy. At a real print shop you only pay for printing, and the moment you order several copies for family or friends, the price per book drops fast.

  For years I ran my own scripts for this. First Google Photos into React, then Hugo, then Elixir. This year, with vision models finally good enough, I rethought it as a web app: clickclickbook.

  Drop a folder of photos, split into chapters by day or by month, let a vision model propose the page layouts, tweak what you like, and download print-ready CMYK PDFs for book and cover. Made two photo books with it this autumn and I am super happy with how they turned out.

  Under the hood: Elixir, Phoenix LiveView, Postgres, Oban, Bunny Magic Containers, and a vision model via OpenRouter.

  I am putting it out there for free, no account needed. Getting attention and making money off side projects is hard enough these days, so maybe it helps a few other people who make photo books.

  Try it: https://www.clickclickbook.com
  The long version: https://www.v01.io/posts/2026/12/clickclickbook/
  The German version: https://www.v01.io/de/posts/2026/12/clickclickbook/
---

For the last ten years I have made photo books. One for every big trip, and one for every year.

At some point I stopped using consumer photo book tools like CEWE. They are too expensive. With them, you pay for their software and their margin on every copy.

At a real print shop you only pay for printing. The price per book drops fast as soon as you order more than one copy, for family or friends.

So for years I kept my own scripts. The first version imported straight from Google Photos into React. Later I built a version in Hugo, then one in Elixir. It worked for me, and only for me.

This year, with better vision models, I rethought the whole thing as a web app: [clickclickbook](https://www.clickclickbook.com/). Drop in a folder of photos, group them by day or by month, let a model propose the page layouts, adjust what you like, and download print-ready PDFs.

I made two photo books with it this autumn, and I am super happy with how they turned out. Now I am putting it online for everyone, for free. I do not want money for it. Getting attention on a side project and turning it into a business is hard enough these days. Maybe it helps a few other people who make photo books.

## What it does

Everything starts with your email address. You get one link and one password, with no account and no app to install. The screenshots below show the public photos from our [Mexico trip]({{< relref "/posts/2026/08/mexico/" >}}).

- **Upload up to 5 GB of originals.** Your files stay untouched with all EXIF metadata intact, and you can download them as a ZIP anytime. Friends can scan a QR code on their phone and add their own photos without a password.

![The Upload view with 130 photos from our Mexico trip](upload.webp)

- **Automatic chapters.** clickclickbook keeps your photos in chronological order by capture time and splits them into chapters: by day (**Travel diary**), by month (**Yearbook**), or **Free** if you want to group them yourself. Drag photos between chapters, then confirm.

![The Chapters view splitting the photos into one chapter per day](chapters.webp)

- **Page layouts from a vision model.** Once you confirm the chapters, Folio (the layout assistant) looks at the photos and timestamps in each chapter and proposes how to group them onto pages, plus cover color ideas. It only proposes: it never deletes photos and never changes their order.
- **Full control in the editor.** Swap templates, flip layouts, zoom and frame photos without cutting the originals, add text or chapter title pages, and style the cover.

![The Design view with Folio's layout proposal and the template picker](design.webp)

- **Edit together, live.** Share the link and password with your family or travel group. Everyone works on the same book at the same time, every change syncs live, and undo works across all views.
- **Print-ready PDFs for any print shop.** You get separate PDFs for book and cover, each in RGB and CMYK (`PDF/X-1a:2001`), sized for A4 landscape (297 x 210 mm). clickclickbook sets the 3 mm inner bleed, 15 mm cover bleed, spine width for your page count, and pads the book to a multiple of four pages. Before you download, the print page checks page count, empty slots, heavy crops, and duplicates. (I ran my [UI hillclimb]({{< relref "/posts/2026/11/ai-ui-hillclimb/" >}}) on this screen too.)

![The Print view with preflight checks, CMYK and RGB downloads, and print specs](print.webp)

The default cover and spine specs match WIRmachenDRUCK's A4 landscape hardcover, with an optional affiliate link at the same price for you. You can take the PDFs to any print shop that accepts PDF photo books.

## What it is not

There are no user accounts, no subscriptions, and no print-shop lock-in.

There is no clipart, no stickers, and no theme store. You get one clean format (A4 landscape), Lato for text, and a small set of templates that hold up in print.

There is no mobile editor. Laying out a photo book belongs in a desktop browser. Only the friend upload link is built for phones.

An album stays online for 100 days. In its last 30 days you can extend it for another 100 days for free, as often as you need, or delete it anytime.

A product is done when there is nothing left to take away.

## Why Elixir and a vision model

Multiple people editing the same book live is what the BEAM was made for. Every edit runs as a command in order under a lock and broadcasts to every open browser.

The app runs on Phoenix and LiveView, with Postgres for state, Bunny Storage for the originals, and Oban for everything that takes longer than a click: image sizes, layout proposals, and PDF rendering with headless Chrome and Ghostscript. Web and worker run on Bunny Magic Containers.

For the layout proposals, the worker sends low-resolution thumbnails and capture timestamps (no filenames, no text) to a vision model through OpenRouter and gets back a strict JSON page assignment. If the model is unavailable or over budget, a local fallback lays out the chapter so nobody waits.

## Try it

Head to [www.clickclickbook.com](https://www.clickclickbook.com/) (there is also a 42-second walkthrough video on the homepage), or jump straight into [make.clickclickbook.com](https://make.clickclickbook.com/) and start a book with your email address.

It is free. You only pay the print shop you choose.

How do you make your photo books, and which print shop do you use?
