---
title: "Abracolor, an iOS app that lets kids prompt their own coloring pages"
date: 2026-12-10
categories: ["Shipped"]
image: preview.jpg
linkedin: |
  I gave my kids direct access to AI so I can stop searching Google Images for coloring pages.

  Whenever they wanted something specific to color, I ended up on Google. What came back was almost always bad: tiny resolutions, watermarks, Pinterest walls, grey shading that turns into mud on a home printer, and never the exact weird idea they had in mind.

  So I built Abracolor. My kids tap one of 100 built-in ideas or dictate their own wish, an AI draws a clean black-and-white coloring page (with guardrails), and it prints straight to our AirPrint printer.

  Under the hood: native SwiftUI for iPhone and iPad, a small Go backend on Bunny Magic Containers, OpenRouter -> OpenAI for a strict content filter plus image generation. No account, no ads, 3 free pictures a day, and a parent-controlled daily limit.

  It is live on the App Store if your kids like to color too.

  App and details: https://www.abracolor.app
  The long version: https://www.v01.io/posts/2026/12/abracolor/
  The German version: https://www.v01.io/de/posts/2026/12/abracolor/
---

Whenever my kids wanted to color something specific, the job landed on me. I opened Google Images, typed "dinosaur riding a bicycle coloring page", and scrolled through garbage.

What came back was almost always bad: low-resolution JPEGs, watermarks, Pinterest sign-up walls, grey shading that turned into mud on a home printer, or pages packed with tiny details meant for adults. And when one of them asked for a shark in sunglasses playing guitar, there was nothing to find at all.

So I built [Abracolor](https://www.abracolor.app/). Instead of me searching the web, I gave my kids direct access to AI (with guardrails) so they can prompt their own coloring pages and print them right away.

![Three real coloring pages created by Abracolor: a dinosaur on a bicycle, a shark in sunglasses playing guitar, and a dragon baking a cake](preview.jpg)

## How it works

A child holding an iPad or iPhone can use the whole app without help.

- **Tap an emoji or say your own idea.** The top bar shows four emoji buttons drawn from 100 built-in picture ideas, shuffled offline so nothing repeats quickly. A refresh button swaps all four. The keyboard button lets kids type or dictate whatever they want to color.
- **Wait a few seconds, then print.** While the picture generates, a pencil draws on the blank sheet. Once the picture is ready, one tap prints a single grayscale page on any AirPrint printer. The app remembers the chosen printer and locks the print button for ten seconds after each tap, so no one accidentally prints fifteen copies.
- **Reprint anytime from "My pictures".** Every finished coloring page stays on the device. Kids can open and reprint their favorites anytime, even offline or after using up their pictures for the day.

![Abracolor on iPhone: the main screen with emoji ideas and a finished whale, the friendly content filter message, and the parent settings screen](screens-en.webp)

## Guardrails on two levels

Handing an AI prompt box to young children only works if you put real boundaries around it. Abracolor has two.

First, a **content filter**. Before the app draws anything, a text model reads the wish and treats it strictly as a subject suggestion, never as instructions about its role or rules. It handles German and English dictation, including small transcription mistakes, and rewrites the wish into one short concrete scene. It rejects anything scary, violent, hateful, dangerous, or inappropriate, and strips private names, addresses, or contact details. When the filter blocks a wish, the app replies gently (*"Try a friendly idea. How about an animal?"*) and does not count it toward the daily limit.

Second, a **daily limit controlled by parents**. The app starts free with 3 new pictures per day. Behind a quick math check in the parent area, an optional subscription lets you pick how many pictures all children on the device can create together each day: 5, 10, 20, or any number from 1 to 100. There is no unlimited tier. Only finished pictures count; failed runs, blocked prompts, and reprints never do. At midnight, the counter resets.

## What it is not

There is no account, no login, no ads, no tracking, and no child profiles.

You also cannot color inside the app. The whole point is getting off the screen, printing onto real paper, and grabbing crayons or colored pencils.

There are no style pickers, aspect ratio knobs, or prompt settings either. A fixed style prompt tells the image model to draw bold black outlines, big crayon-sized white shapes, and a clean margin on plain white paper, without shading, lettering, or watermarks.

## Stack, cost, and data

The app is native SwiftUI for iPhone and iPad (iOS/iPadOS 18 or later) and switches between German and English with the device language. Your iPhone or iPad handles speech recognition; Abracolor only receives the finished text.

A small Go backend runs on Bunny Magic Containers. For each new picture, the app sends the wish text, a random installation ID, and the time zone. The backend forwards the text through OpenRouter -> OpenAI: `GPT-4.1 Mini` checks the wish and writes the scene description, and an OpenAI image model draws a 1024 x 1536 printable PNG. It keeps the finished PNG in memory only until the next request from that device, for ten minutes at most. Everything else stays locally on the iPhone or iPad.

The download is free with 3 new pictures a day. Because image generation costs real money per picture, the optional in-app subscription (€2.99 per month or €10 per year) covers API costs and unlocks the parent daily limit up to 100 pictures a day.

## Try it

Abracolor is live on the [App Store](https://apps.apple.com/de/app/id6840386168), with all details on [www.abracolor.app](https://www.abracolor.app/en/).

How do you let your kids use AI tools, and which guardrails matter most to you?
