---
title: "Abracolor, an iOS app that lets kids prompt their own coloring pages"
date: 2026-12-10
categories: ["Shipped"]
image: preview.jpg
linkedin: |
  It started when I gave my youngest my old multifunction printer. Then he wanted to print coloring pages on it (again).

  Searching for coloring pages for kids, if you have never been through that, takes forever. They stand next to my desk for minutes scrolling through Google Images and finding nothing.

  So I built Abracolor, a small app where kids prompt and print their own coloring pages over AirPrint. My older kid is already getting really impressive results, and kids learn the art and the limits of prompting along the way.

  A system prompt on my side guards every request and makes sure every output is an actual coloring page. Under the hood: SwiftUI for iPhone and iPad, Go on Bunny Magic Containers, OpenRouter -> OpenAI.

  The free version gives you 3 pictures a day; with a subscription parents set the daily limit up to 100. Message me if you want a free yearly subscription. Maybe it helps a few of you get through the Christmas holidays. 🎄

  App: https://www.abracolor.app/en/
  Post: https://www.v01.io/posts/2026/12/abracolor/
---

It started when I gave my youngest my old multifunction printer. Then he wanted to print coloring pages on it (again).

Searching for coloring pages for kids, if you have never been through that, takes forever. They stand next to my desk for minutes scrolling through Google Images, only to find low-res JPEGs, watermarks, Pinterest walls, or nothing at all.

So I built [Abracolor](https://www.abracolor.app/en/), a small app where kids prompt and print their own coloring pages. My older kid is already getting really impressive results out of it. Along the way, kids also learn the art and the limits of prompting.

![Three real coloring pages created by Abracolor: a dinosaur on a bicycle, a shark in sunglasses playing guitar, and a dragon baking a cake](pages.jpg)

## How it works

- **Pick an idea or say your own.** Four emoji buttons pull from 100 offline ideas; a refresh button swaps them. The keyboard button lets kids type or dictate anything they want to color.
- **Print over AirPrint.** One tap sends a single grayscale page to your printer. Abracolor remembers the printer and locks the print button for ten seconds so nobody accidentally prints fifteen copies.
- **Reprint anytime.** Finished pages stay on the device in "My pictures" for offline reprints.

![Abracolor on iPhone: the main screen with emoji ideas and a finished whale, the friendly content filter message, and the parent settings screen](preview.jpg)

## Guardrails

Giving young kids a prompt box needs two boundaries:

- **System prompt and content filter.** Before drawing, `GPT-4.1 Mini` treats the child's text strictly as a subject suggestion, strips private names or contact details, and rejects anything scary, violent, hateful, dangerous, or inappropriate. A system prompt on my side also makes sure the output is always a clean coloring page. Blocked wishes get a gentle reply (*"Try a friendly idea. How about an animal?"*) and do not count toward the daily limit.
- **Daily limit.** The free version gives you 3 pictures a day. Behind a math check, a subscription (€2.99/month or €10/year) lets parents set how many pictures their kids can create per day, up to 100. There is no unlimited tier. Only finished pictures count; failed runs and reprints never do.

## Stack and data

The app is native SwiftUI for iPhone and iPad (German and English). Your device handles dictation; Abracolor only receives text.

A small Go backend on Bunny Magic Containers forwards the wish, a random installation ID, and time zone through OpenRouter -> OpenAI (`GPT-4.1 Mini` plus an image model). Finished PNGs stay in server memory for at most ten minutes; saved pictures stay on your device.

## Try it

Abracolor is free on the [App Store](https://apps.apple.com/de/app/id6840386168), with details on [www.abracolor.app](https://www.abracolor.app/en/). If you want to try it with your kids, message me and I will send you a free yearly subscription. Maybe it helps a few of you get through the Christmas holidays. 🎄
