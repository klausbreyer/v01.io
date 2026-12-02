---
title: "Abracolor: Support and Privacy"
date: 2026-12-02
description: "Support, usage limits and privacy information for Abracolor on iPhone and iPad."
build:
  list: never
sitemap:
  disable: true
noindex: true
---

Abracolor turns a picture idea into a printable coloring page on iPhone and iPad. You can choose a motif, type an idea or use the keyboard's dictation feature.

## Support

Write to [kb@v01.io](mailto:kb@v01.io) for help with Abracolor. Include your app version, device model and a description of the problem. Please leave out private picture ideas and other personal information that is not needed to answer your question.

Creating pictures requires an internet connection. Saved pictures remain available offline. Printing requires an AirPrint-compatible printer reachable from your device.

Each installation can create ten pictures per rolling hour. The service also has a shared limit of 50 generation attempts per UTC day across all users. When a limit is reached, new pictures must wait; saved pictures and printing remain available. Failed attempts count toward the shared daily limit, but not the hourly allowance.

## Privacy policy

This policy applies to Abracolor. Visits to this website are covered by the [v01.io privacy policy]({{< relref path="/pages/imprint" lang="en" >}}).

### Controller and contact

Klaus Breyer<br>
Erich-Nehlhans-Str. 27<br>
10247 Berlin, Germany<br>
Email: [kb@v01.io](mailto:kb@v01.io)

### Creating a picture

When you request a picture, the app sends your idea as text to my service, hosted by bunny.net. It also sends a random installation identifier, which the app creates on first use. The identifier lets the service return the correct picture and enforce usage limits. Network requests expose your IP address and technical connection data to the hosting infrastructure.

The service sends your text to OpenRouter for processing by an AI model. A text model prepares a scene description, and an image model creates the coloring page. The current model configuration uses OpenAI models through OpenRouter. The service does not include your installation identifier in these AI requests. Providers receive the text and technical request data needed to process it.

The app does not upload photos, your saved picture collection or microphone recordings. If you use dictation, iOS or iPadOS converts speech into text before Abracolor sends the text. Apple's dictation settings and privacy information apply to that step.

Do not include names, addresses, contact details or other sensitive information in picture ideas. Parents and guardians should help children choose ideas without personal details. Automated filtering aims to reject unsuitable requests, but is not a guarantee about generated content.

### Storage and service providers

The app saves received pictures on your device. It also stores preferences, usage times and, while a request is pending, the idea and job identifier needed to resume the download. Deleting the app and its data removes this local collection. Device backups may retain copies according to your Apple backup settings.

My service holds the current result in memory until the next accepted request from that installation or for up to ten minutes after processing finishes. It does not keep a permanent picture archive. Usage timestamps enforce the one-hour allowance. Inactive installation records are cleared on later generation requests or when the service restarts. Technical errors can be written to service logs; the application does not deliberately log complete picture ideas.

The ten-minute limit applies to my service's result cache, not to all processing by other providers. OpenRouter and its model providers have their own retention and safety practices. These can depend on the endpoint and provider settings. I do not promise zero retention or that every provider excludes training. Details are available in [OpenRouter's data collection documentation](https://openrouter.ai/docs/guides/privacy/data-collection), its [privacy policy](https://openrouter.ai/privacy), and [bunny.net's privacy policy](https://bunny.net/privacy/).

Using OpenRouter and its model providers can involve processing outside the EU or EEA, including in the United States. OpenRouter describes the transfer safeguards it relies on, including adequacy decisions and standard contractual clauses, in its privacy policy.

Abracolor has no advertising, advertising identifier, third-party analytics SDK or separate app account. I do not sell personal data or use picture ideas for advertising. AirPrint passes a selected picture to the printer through Apple's printing system.

### Purposes and legal bases

I process picture requests and necessary service data to provide the app's requested functions under Article 6(1)(b) GDPR. Processing needed to protect the service, diagnose failures and enforce usage limits is based on Article 6(1)(f) GDPR. My legitimate interests are operating a reliable service and preventing abuse. The app does not make decisions with legal or similarly significant effects about you.

### Support and purchases

If you email me, I process your email address, message and any information you provide to answer your request. I use Google Workspace for email. Google may process this data outside the EU or EEA, including in the United States. Its [Cloud Data Processing Addendum](https://cloud.google.com/terms/data-processing-addendum/) describes its transfer safeguards.

Support concerning your purchase or use of the app is handled under Article 6(1)(b) GDPR. Other enquiries are handled under Article 6(1)(f) GDPR, based on my interest in responding. I retain correspondence for the time needed to handle the request and follow-up questions, unless legal retention duties or the defence of legal claims require longer storage.

Apple handles App Store purchases, payment and downloads. Abracolor does not send me your payment details or Apple Account credentials. See [Apple's privacy policy](https://www.apple.com/legal/privacy/).

### Your rights

Where I process your personal data, you may request access, correction, deletion, restriction of processing and data portability, subject to the applicable legal requirements. Write to [kb@v01.io](mailto:kb@v01.io). I cannot remotely access or delete pictures stored only on your device.

You may object to processing based on legitimate interests on grounds relating to your particular situation. Where processing relies on consent, you may withdraw it with effect for the future.

You may complain to a data protection supervisory authority, particularly where you live. The authority responsible for me is the [Berlin Commissioner for Data Protection and Freedom of Information](https://www.datenschutz-berlin.de/buergerinnen-und-buerger/beschwerde).

Last updated: 2 December 2026.
