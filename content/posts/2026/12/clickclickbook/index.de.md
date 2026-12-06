---
title: "clickclickbook, ein kostenloses Fotobuch-Tool für jede Druckerei"
date: 2026-12-06
categories: ["Shipped"]
image: preview.jpg
linkedin: |
  Mal wieder ein Sideproject von mir: clickclickbook.

  Seit ca. 10 Jahren bin ich für die Fotoalben bei uns zuständig. Irgendwann bin ich dazu übergegangen, einer richtigen Druckerei (WIRmachenDRUCK) PDFs zu schicken, statt dafür Tools von Apple oder CEWE zu nutzen. Ist günstiger und man hat mehr Freiheit.

  Die PDFs habe ich dann natürlich immer von Software generieren lassen. Anfangs war das Google Photos direkt in React eingebunden, über die Jahre hatte ich dann eine Version mit Hugo, dann Elixir usw. Im Prinzip habe ich die letzten Jahre immer genauso viel Zeit in meine Automatisierung gesteckt, wie ich sonst in ein normales Fotobuch gesteckt hätte. Aber dieses Jahr habe ich die Learnings aus den letzten 10 Jahren mit Agenten in eine SaaS-Version integriert, die jetzt auch von Dritten genutzt werden darf.

  Das Ganze heißt clickclickbook und ich habe damit jetzt schon zwei Fotobücher gemacht, und zumindest für meinen Workflow passt es perfekt. Fotobücher machen sich damit sehr effizient an!

  Ganze Ordner von Fotos importieren
  Gruppieren nach Tagen (Urlaubsbuch) oder Monaten (Jahresalbum)
  Dann schlägt ein Vision-Modell vor, wie die Bilder auf Seiten zu gruppieren sind
  Anschließend optimieren, zurechtzupfen und ein korrektes (!) CMYK-PDF generieren

  Ich stelle das einfach mal rein, probiert es gerne aus. Ich habe erstmal keine Pläne, dafür Geld zu nehmen. Sollte es tatsächlich viel genutzt werden, nehme ich vielleicht mal Geld für Hosting / AI. Die meisten Nebenprojekte scheitern ja nicht an Kosten, sondern daran, dass sie ungenutzt sterben ;) Zumindest bei mir. Deshalb einfach mal so das Angebot.

  Hosting und AI gehen auf mich. Eure Daten landen im Zweifel bei Hetzner (Postgres), Bunny (Hosting + S3) und OpenRouter -> Open Inference (AI).

  Anbei noch ein kleines Promo-Video (erstellt von Gemini Neon).

  Ausprobieren: https://www.clickclickbook.com
  Die lange Version: https://www.v01.io/de/posts/2026/12/clickclickbook/
  Die englische Version: https://www.v01.io/posts/2026/12/clickclickbook/
---

Seit ca. zehn Jahren bin ich bei uns für die Fotoalben zuständig. Irgendwann bin ich dazu übergegangen, einer richtigen Druckerei (z. B. WIRmachenDRUCK) PDFs zu schicken, statt Tools von Apple oder CEWE dafür zu nutzen. Ist günstiger und man hat mehr Freiheit.

Die PDFs habe ich von Software generieren lassen: anfangs Google Photos direkt in React eingebunden, über die Jahre eine Version mit Hugo, dann Elixir usw. Im Prinzip habe ich die letzten Jahre genauso viel Zeit in meine Automatisierung gesteckt, wie ich sonst in ein normales Fotobuch gesteckt hätte.

Dieses Jahr habe ich die Learnings aus den letzten zehn Jahren mit Agenten in eine SaaS-Version gesteckt, die jetzt auch Dritte verwenden dürfen: [clickclickbook](https://www.clickclickbook.com/). Zwei Fotobücher habe ich damit schon gemacht, und zumindest für meinen Workflow passt es perfekt.

![Unser Regal mit gedruckten Fotobüchern von 2020 bis 2026](preview.jpg)

## Mein Workflow

Du startest mit deiner E-Mail-Adresse und bekommst Link und Passwort, ohne Account und ohne App zum Installieren. Die Screenshots zeigen unsere [Mexiko-Reise]({{< relref "/posts/2026/08/mexico/" >}}).

- **Ganze Ordner von Fotos importieren.** Bis zu 5 GB Originale inklusive EXIF-Daten. Freund:innen laden ihre Fotos per QR-Code vom Handy dazu.

![Die Upload-Ansicht mit 130 Fotos von unserer Mexiko-Reise](upload.webp)

- **Nach Tagen oder Monaten gruppieren.** Chronologisch nach Aufnahmezeit als Urlaubsbuch (Tage), Jahresalbum (Monate) oder frei sortiert.

![Die Kapitel-Ansicht mit automatischer Aufteilung nach Tagen](chapters.webp)

- **Seiten vom Vision-Modell vorschlagen lassen und zurechtzupfen.** Ein Vision-Modell schlägt vor, wie die Bilder auf Seiten zu gruppieren sind, ohne je ein Foto zu löschen oder die Reihenfolge zu ändern. Danach tauschst du Vorlagen, setzt Ausschnitte, gestaltest das Cover und arbeitest live mit Familie oder Reisegruppe am selben Buch.

![Die Design-Ansicht mit Layout-Vorschlag und Vorlagen-Auswahl](design.webp)

- **Ein korrektes (!) CMYK-PDF generieren.** Buch und Cover kommen getrennt als CMYK (`PDF/X-1a:2001`) und RGB in A4 quer heraus, inklusive Anschnitt, Rückenbreite und Prüfungen vor dem Download. (Auf diese Seite habe ich auch meinen [UI-Hillclimb]({{< relref path="/posts/2026/11/ai-ui-hillclimb/" lang="en" >}}) losgelassen.)

![Die Druckansicht mit Prüfungen, CMYK- und RGB-Downloads sowie Druckdaten](print.webp)

## Was es nicht ist

Es gibt keine Nutzerkonten, keine Abos und keine Bindung an eine Druckerei. Cliparts, Sticker und einen mobilen Editor gibt es ebenfalls nicht. Du bekommst ein Format (A4 quer), Lato als Schrift und ein paar Vorlagen, die im Druck funktionieren.

Alben bleiben 100 Tage online. Du kannst sie kostenlos verlängern oder jederzeit löschen.

## Kosten, Stack und Daten

Ich habe erstmal keine Pläne, dafür Geld zu nehmen. Sollte es tatsächlich viel genutzt werden, nehme ich vielleicht mal Geld für Hosting / AI. Die meisten Nebenprojekte scheitern ja nicht an Kosten, sondern daran, dass sie ungenutzt sterben ;) Zumindest bei mir.

Bis dahin gehen Hosting und AI auf mich. Die App läuft auf Elixir, Phoenix LiveView und Oban. Deine Daten landen im Zweifel bei Hetzner (Postgres), Bunny (Hosting + S3) und OpenRouter -> Open Inference (Vision-Modell; fällt es aus, springt ein lokaler Fallback ein).

## Probier es aus

Schau auf [www.clickclickbook.com](https://www.clickclickbook.com/) vorbei (dort gibt es auch ein kleines Promo-Video, erstellt von Gemini Neon) oder starte direkt auf [make.clickclickbook.com](https://make.clickclickbook.com/).

Wie machst du deine Fotobücher, und bei welcher Druckerei lässt du drucken?
