---
title: "53 Fake Applications in One Hiring Pipeline: What PDF Forensics Revealed"
date: 2026-12-09
categories: ["Remote"]
image: preview.png
linkedin: |
  After my post on North Korean remote job scammers, a ZDF production company reached out for a TV report.

  Instead of pulling five anecdotal examples, I exported all 186 rejected applications (369 files) from our Elixir job ad and had an AI agent run forensic checks across the whole batch.

  53 of 186 applications (28.5%) were high-confidence fakes. 41 came from just 8 operator clusters, and 7 of my 11 intro calls were on that list. Six "independent" EU developers even generated their CVs inside the same 3 minutes and 36 seconds.

  I wrote up every technical pattern we found, fully anonymized, so you can catch them before burning 45 minutes on a call.

  English: https://www.v01.io/posts/2026/12/scammer-cv-forensics/
  German: https://www.v01.io/de/posts/2026/12/scammer-cv-forensics/
---

After I published [How to Spot North Korean Scammers When Hiring EU Remote Developers]({{< relref "/posts/2025/11/north-korea-scammers/" >}}), a production company working for German public broadcaster ZDF reached out for a TV report.

That first post came from gut feeling and a handful of weird intro calls. For the report, I wanted real data instead of five hand-picked anecdotes.

So I exported all **186 rejected applications** (369 files) from our Senior Fullstack Engineer (Elixir/Phoenix) listing on join.com and had an AI agent run forensic analysis across the entire set.

The numbers surprised even me.

- **53 of 186 applications (28.5%)** were high-confidence fakes across 50 distinct personas (three applied twice under different email addresses).
- **41 of those 53** traced back to just **8 operator clusters** through shared PDF metadata, batch timestamps, cloned text, or reused phone numbers.
- **7 of 11 candidates** who made it to my intro call stage sat on that list.

![Manual screening vs. PDF forensics across 186 rejected applications: 53 high-confidence fakes, 41 in 8 clusters, 7 of 11 intro calls, 0 of 53 on GitHub](preview.png)

## The Numbers at a Glance

| Metric | Count |
|---|---|
| Rejected applications analyzed (join.com) | 186 (369 files) |
| High-confidence fake applications | **53 (28.5%, 50 personas)** |
| Linked to 8 operator clusters | **41 of 53** |
| Reached intro call / no-show with me | **7 of 11** |
| No GitHub account or personal blog | **53 of 53 (100%)** |
| Brand-new LinkedIn profile (late 2025 hex suffix) | **35 of 53 (66%)** |
| Rare job-ad keyword `daisyUI` in CV | **32 of 53 (60%)** |
| US Letter PDF (`612 x 792 pt`) despite EU location | **27 of 53 (51%)** |
| `@outlook.com` email address | **25 of 53 (47%)** |
| Rare process keyword `Shape Up` in CV | **15 of 53 (28%)** |
| Created with Chinese `WPS Writer` / `WPS 文字` | **14 of 53 (26%)** |

## Why There Are No Names in This Post

You will not find any applicant names, email addresses, phone numbers, or LinkedIn URLs here.

These are strong technical findings, not legal verdicts. Some personas may also reuse names or details stolen from real people. For other hiring managers, the patterns matter, not naming individuals.

One technical note on the dataset: join.com occasionally renames or numbers files on export, so filenames alone prove nothing. The file contents and internal PDF metadata (author, creator, timezone, page size, embedded links) stayed untouched originals.

## Layer 1: What Sits Inside the PDF Metadata

Read one CV at a time, and most of them pass a quick scan. Put all 369 PDFs side by side, and an industrial operation shows up.

![Composite of anonymized forensic signals inside a fake EU CV PDF: hidden mailto link to another persona, WPS Chinese creator and shared author, UTC+08:00 timezone, and US Letter page size](pdf-metadata-anatomy.png)

### The 3-minute assembly line

On the morning of November 4, 2025, six "independent" EU developers from Poland and Finland generated their CVs between `08:35:30` and `08:39:06 UTC` - a span of **3 minutes and 36 seconds**.

Every file came out of the exact same `Chrome/141` Windows browser template (`Skia/PDF m141`) with the same layout and section phrasing. Two of the "Finnish" applicants shared the exact same Finnish phone number. Three of the six made it into my intro call pipeline.

Twelve minutes later, two of those intro-call candidates generated their cover letters **19 seconds apart** (`08:51:35` and `08:51:54 UTC`) on the same browser engine.

![Anonymized timeline of Cluster B on November 4, 2025: six CVs generated in 3 minutes 36 seconds, shared phone number between #1 and #2, three reaching intro calls, and two cover letters generated 19 seconds apart](batch-timeline.png)

### Shared authors, Chinese Office, and scripted PDFs

Other clusters left fingerprints in the PDF metadata:

- **Shared author `Orion` + `WPS Writer`:** 9 applications (8 personas) from Poland, Romania, and Finland came from the same author string and Chinese office suite.
- **Shared author `aaa` / `AAA`:** 5 applications across Poland, Belgium, and Finland, including the "all-star consultancies plus Oxford" profile I mentioned in my first post.
- **80.7% cloned CV from Chinese `WPS 文字`:** Two applicants claiming Austria and Slovakia submitted CVs with 80.7% identical text and author `Administrator`. One set carried the Chinese-locale creator string `WPS 文字`.
- **Programmatic Python PDFs:** 4 applicants used Python's `ReportLab PDF Library` (`author: (anonymous)`), all with `@outlook.com` addresses, Polish phone numbers, bolded job-ad keywords, and the exact same `60,000 EUR` salary expectation.
- **Hourly print runs:** 3 "Polish" CVs printed about an hour apart (`12:53`, `14:05`, `15:05`, timezone `-08:00`) through `Foxit Reader PDF Printer 7.0.1.831`, all requesting the same start date and listing invented Elixir certificates.

### Timezones and paper size

In Europe, word processors default to DIN A4 (`595 x 842 pt`). **51% of the flagged EU applicants** sent US Letter (`612 x 792 pt`).

Several "Polish" PDFs carried creation timestamps in **UTC `+08:00`** (China Standard Time), alongside `+06:00` and `+05:30`. Two double-applicants in the `+08:00` cluster even shared the same previous employers and the exact same phone number, once with a `+49` prefix and once with `+48`.

Then I checked my own calendar. All 7 intro calls and no-shows on my calendar were booked between **09:00 and 13:45 CET**. That is 16:00 to 21:45 in China and 17:00 to 22:45 in Pyongyang.

### Hidden `mailto:` leaks

Two applicants edited the visible email address in their CV template in Google Docs or Word, but forgot to update the clickable hyperlink underneath.

On screen, the PDF showed the applicant's email. Inside the PDF's `/URI` annotation, the `mailto:` target still pointed to a completely different fake persona. One of those two made it all the way to an intro call with me.

A third applicant skipped the template edit altogether and uploaded another persona's CV under his own name.

## Layer 2: The LLM Footprint and the 10-Second Check

Even without opening a PDF inspector, the text itself breaks down fast once you know where to look.

### Accidental honeypots and forgotten prompts

Our job description included a few uncommon choices: `daisyUI`, `Shape Up`, `data separation`, `key management`, `developer happiness`, and `pragmatism with craftsmanship`. Real senior Elixir engineers rarely list that combination in a resume.

Among the 53 flagged profiles, **60% included `daisyUI`** and **28% included `Shape Up`**, often bolded straight inside their experience bullets.

Some operators forgot to clean up the LLM output before exporting:

- One CV still contained the literal line `Keywords from Job Description: Elixir, Phoenix, LiveView, TailwindCSS, daisyUI, encryption, key management, data privacy, GDPR`.
- One cover letter started with `Paragraph 1 - Problem:` and carried a Chinese full-width comma (`，`) right after a Polish city name.
- One intro-call candidate left LLM hedges verbatim in his CV: `Azure-like key rotation patterns (conceptual)` and `Shape Up-like`.

### Hallucinated company-product pairs

When an operator asks an LLM to tailor a fake CV to a healthcare SaaS job ad, the model keeps real employer names and rewrites what those companies build to match your domain.

A 10-second search blows the cover immediately. Real examples from our intro calls and screening pool:

- Senior-care Elixir software at **Amazon**, plus an invented **"Google CareConnect"**
- A patient platform built at **Workiz** (a CRM for locksmiths and field-service trades)
- A hospital EHR with HL7/FHIR in Elixir built at **DevCycle** (a feature-flag tool)
- A privacy-focused finance platform built at **F-Secure** (an antivirus vendor)
- Patient intake forms built at **Bunnyshell** (a DevOps environment tool)
- Invented certifications from the **"Elixir Foundation"**, **"Elixir Association"**, and **"Elixir Academy"**

### East Asian universities on EU profiles

Many Polish, Romanian, and Finnish personas listed degrees from the University of Tokyo, HKUST, NTU Singapore, National Taiwan University, Nanzan University, Zhejiang University, or the National University of Mongolia.

That detail is not random. It gives a ready-made explanation for why an East Asian person with a Polish or Finnish name joins the video call.

## Layer 3: Platform and Screening Tells

Three more signals showed up in the screening data before anyone even opened a PDF.

- **Zero technical footprint:** All **53 of 53** had no GitHub account and no personal blog.
- **Brand-new LinkedIn accounts:** **35 of 53 (66%)** used default LinkedIn URLs ending in hex suffixes from `36x` through `3ax`. LinkedIn's trailing hex digits increment chronologically over time, and that range points straight to accounts created in late 2025. Several candidates even listed two different fresh LinkedIn URLs between join.com and their CV.
- **Screening mismatches:** Almost everyone offered to start within 0 to 6 days despite listing a current permanent EU job with no notice period. Several entered a monthly rate (`4,500` to `6,000 EUR`) into the annual compensation field.

## What This Means for Hiring (Without Losing Your Humanity)

Before you turn this into a rigid filter, keep one warning in mind: **no single signal proves anything.**

A real European developer can accidentally export US Letter from Google Docs, have no public GitHub, prefer Outlook, or have studied in Tokyo. Rejecting candidates on a single signal will produce false positives and amplify bias.

A case only holds when independent signals stack up: a fresh LinkedIn account plus Chinese PDF metadata plus a hallucinated employer product plus word-for-word job-ad mirroring.

If you are hiring remote engineers right now, a two-minute check before booking a 45-minute call saves hours:

- **Watch 1 or 2 niche details from your own job ad.** Word-for-word, bolded echoing of uncommon stack or process terms is your fastest red flag.
- **Run the 10-second company-vs-product check.** Pick one claimed employer and ask whether that company actually builds anything close to the domain described in the bullets.
- **When something feels off, inspect the PDF metadata.** Check creator, author, timezone, page size, and underlying `mailto:` links. When you receive a wave of similar applications, compare them as a batch instead of one by one.
- **Look at the LinkedIn URL and developer footprint.** A brand-new account paired with zero code, talks, or posts across a claimed 8-year senior career deserves a closer look before you spend an hour on a call.

In my first post, I wrote that I would rather interview someone whose kid interrupts the call because daycare is closed. After going through 369 files, that feels even truer. The fakes look spotless on paper until you look inside the PDF.

How are you screening remote engineering applications right now, and have you checked the metadata of your own pipeline yet?
