---
title: "vocalhost, a Mac app that records and transcribes calls locally"
date: 2026-12-05
draft: true
categories: ["Shipped"]
image: preview.png
linkedin: |
  I wanted to record calls on my Mac and get a clean transcript afterwards. Without a bot joining the meeting, without uploading audio to someone else's cloud, and without a subscription.

  Every tool I tried was either a notetaker bot that makes every call awkward, or a bloated suite with accounts, AI summaries, calendars, and virtual audio drivers. I just wanted a simple app that does what it promises.

  So I built vocalhost (localhost for your voice). It records your microphone and system audio on separate tracks and transcribes both offline with a bundled Whisper model.

  Under the hood: native Swift, ScreenCaptureKit, AVAudioEngine, and WhisperKit on CoreML. Sandboxed, with no network entitlement at all.

  The public beta is open on TestFlight (Mac App Store review is running). Link in the first comment.

  TestFlight: https://testflight.apple.com/join/n1W2tb1r
  The long version: https://www.v01.io/posts/2026/12/vocalhost/
  The German version: https://www.v01.io/de/posts/2026/12/vocalhost/
---

I take a lot of calls where I want to listen, not type. Afterwards I want to check what someone said, without relying on half-finished notes.

So I went looking for a Mac app that records a call and gives me a transcript. Nothing fancy. Just something simple that does what it promises.

## Why?

Every tool I found fell into one of two camps.

The first camp sends a notetaker bot into your call. Everyone in the room suddenly stares at "Klaus's AI Notetaker", every word goes straight to someone else's cloud, and you pay a monthly subscription for the privilege.

The second camp lives on your Mac, but tries to run your whole workweek: accounts, calendar sync, AI summaries, action-item boards, workspaces, and often a virtual audio driver you have to install and debug first. I did not want a meeting platform. I wanted a record button and a text file.

So I did what I had done with [Texttile]({{< relref "/posts/2026/08/texttile/" >}}) and [SMB Olek]({{< relref "/posts/2026/09/smb-olek/" >}}). I had the need myself, so I built the small thing I wanted. It is called **vocalhost**, like localhost for your voice, because nothing leaves your Mac.

![vocalhost: local call recorder and transcriber for macOS](preview.png)

## What it does

Pick a folder, press record, stop when the call ends, read the transcript. That is the whole app.

![The vocalhost recorder window with microphone selection, output options, and record button](recorder.png)

- **Two tracks on one clock:** vocalhost records your microphone (`You`) and system audio (`Others`) as separate audio files. Both tracks start on the same recording clock, and dropouts become silence so playback and timestamps never drift apart.
- **Built-in echo cancellation:** your microphone runs through macOS voice processing, the same echo cancellation FaceTime uses. Even when a call plays through speakers, the other voices stay out of your track. If macOS rejects that combination for a device, the app falls back to the plain microphone and warns you to use headphones.
- **Offline Whisper transcription:** the speech model (`whisper-large-v3`, about 630 MB) ships inside the app bundle. When you stop recording, it transcribes both tracks on your Mac. No server, no API key, no internet connection.
- **German and English in the same call:** vocalhost splits each track at speech pauses and detects the language for each utterance. When a conversation switches between German and English, each line stays in the right language.
- **Plain files in your folder:** every recording lands in a folder stamped with date, weekday, and time (for example `2026-12-05 Sat 14-30/`). Every file inside carries the same stamp (`me.m4a`, `other.m4a`, `transcript.md`), so a file stays identifiable even if you move or share it. Besides Markdown, you can save plain text with millisecond timecodes or JSON. If you only want text, one checkbox deletes the audio files once a transcript with content is on disk.
- **Stays out of the way:** a single native window, a menu bar icon that turns into a red dot with a timer while recording, and a safeguard against quitting by accident mid-call. You can reopen any saved folder later through `File > Open Recording`.

![The vocalhost transcript window showing speaker labels, timestamps, Copy, and Show in Finder](transcript.png)

One thing matters to me: recording calls requires consent. The window reminds you to ask everyone before you start, and to ask them to confirm again once recording is running.

## What it is not

No meeting bot. No cloud storage. No account, no login, no analytics, no subscription.

There is no calendar integration, no AI summary, no action-item extraction, and no CRM sync. You get a clean Markdown file in a folder you control. If you want to drop that file into another tool or an LLM afterwards, that is your choice.

I built it for myself because I wanted an app that does one job well. A product is done when there is nothing left to take away.

## Why native macOS

macOS 15 already brings the hard parts. `ScreenCaptureKit` captures system audio without third-party audio drivers like BlackHole. `AVAudioEngine` handles microphone capture and echo cancellation. WhisperKit runs the bundled model on Apple Silicon through CoreML.

On the first launch, CoreML compiles the model for the Neural Engine, which takes a couple of minutes. macOS caches that compile, so later launches load in seconds.

The best part of going native and sandboxed is the entitlements file: vocalhost has no network entitlement at all. The operating system itself enforces that audio and transcripts stay on your machine.

## Try it

vocalhost is open as a public beta on [TestFlight](https://testflight.apple.com/join/n1W2tb1r). Version 0.1.0 is also waiting for Mac App Store review (7 EUR once, no subscription).

You need a Mac with Apple Silicon and macOS 15 or later. Support and privacy details live on the [vocalhost page]({{< relref "/pages/vocalhost" >}}).

How do you keep track of important calls without inviting a bot into the room?
