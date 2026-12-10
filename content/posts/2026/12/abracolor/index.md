---
title: "Abracolor, an iOS app that lets kids prompt their own coloring pages"
date: 2026-12-10
categories: ["Shipped"]
image: preview.jpg
linkedin: |
  I gave my kids direct access to AI so I can stop searching Google Images for coloring pages.

  Google's results were always bad: watermarks, Pinterest walls, muddy shading, and never the shark in sunglasses playing guitar they asked for.

  So I built Abracolor. Kids tap one of 100 built-in ideas or dictate their own wish, AI draws a clean black-and-white page (with guardrails), and one tap prints it over AirPrint.

  SwiftUI for iPhone and iPad, Go on Bunny Magic Containers, OpenRouter -> OpenAI. No account, no ads, 3 free pictures a day.

  App: https://www.abracolor.app/en/
  Post: https://www.v01.io/posts/2026/12/abracolor/
---

Whenever my kids wanted to color something specific, I ended up on Google Images scrolling through garbage: low-res JPEGs, watermarks, Pinterest walls, and grey shading that turns into mud on a home printer. And when one of them asked for a shark in sunglasses playing guitar, nothing came up at all.

So I built [Abracolor](https://www.abracolor.app/en/). Instead of searching Google, I gave my kids direct access to AI (with guardrails) so they can prompt and print their own coloring pages.

![Three real coloring pages created by Abracolor: a dinosaur on a bicycle, a shark in sunglasses playing guitar, and a dragon baking a cake](preview.jpg)

## How it works

- **Pick an idea or say your own.** Four emoji buttons pull from 100 offline ideas; a refresh button swaps them. The keyboard button lets kids type or dictate anything they want to color.
- **Print over AirPrint.** One tap sends a single grayscale page to your printer. Abracolor remembers the printer and locks the print button for ten seconds so nobody accidentally prints fifteen copies.
- **Reprint anytime.** Finished pages stay on the device in "My pictures" for offline reprints.

![Abracolor on iPhone: the main screen with emoji ideas and a finished whale, the friendly content filter message, and the parent settings screen](screens.webp)

## Guardrails

Giving young kids a prompt box needs two boundaries:

- **Content filter.** Before drawing, `GPT-4.1 Mini` treats the child's text strictly as a subject suggestion, strips private names or contact details, and rejects anything scary, violent, hateful, dangerous, or inappropriate. Blocked wishes get a gentle reply (*"Try a friendly idea. How about an animal?"*) and do not count toward the daily limit.
- **Daily limit.** Free starts with 3 pictures a day. Behind a math check, an optional subscription (€2.99/month or €10/year) lets parents set 1 to 100 pictures a day for the device. There is no unlimited tier. Only finished pictures count; failed runs and reprints never do.

## What it is not

Abracolor has no account, no ads, no tracking, no child profiles, and no coloring inside the app. The point is getting off the screen onto real paper with crayons.

There are no style knobs either. A fixed prompt always asks for bold black outlines and big white shapes on plain white paper, without shading or watermarks.

## Stack and data

The app is native SwiftUI for iPhone and iPad (iOS/iPadOS 18+, German and English). Your device handles dictation; Abracolor only receives text.

A small Go backend on Bunny Magic Containers forwards the wish, a random installation ID, and time zone through OpenRouter -> OpenAI (`GPT-4.1 Mini` plus an image model). Finished PNGs stay in server memory for at most ten minutes; saved pictures stay on your device.

## Try it

Abracolor is free on the [App Store](https://apps.apple.com/de/app/id6840386168), with details on [www.abracolor.app](https://www.abracolor.app/en/).

How do you let your kids use AI, and which guardrails matter most to you?
