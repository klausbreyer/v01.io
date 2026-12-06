---
title: "clickclickbook, ein kostenloses Fotobuch-Tool für jede Druckerei"
date: 2026-12-06
categories: ["Shipped"]
image: preview.jpg
linkedin: |
  Ich mache seit 10 Jahren Fotobücher. Von jedem großen Urlaub, von jedem Jahr.

  Irgendwann habe ich aufgehört, die üblichen Fotobuch-Tools wie CEWE zu nehmen. Zu teuer: Bei jedem einzelnen Exemplar bezahlt man die Software gleich mit. Bei einer richtigen Druckerei zahlt man nur für den Druck, und sobald man mehrere Exemplare für Familie oder Freund:innen bestellt, geht der Preis pro Buch enorm runter.

  Jahrelang hatte ich dafür meine eigenen Skripte. Erst direkt aus Google Fotos in React importiert, dann eine Version in Hugo, dann eine in Elixir. Dieses Jahr, mit dem Fortschritt der Vision-Modelle, habe ich es einfach mal als Web-App neu gedacht: clickclickbook.

  Fotos hochladen, automatisch nach Tag oder Monat in Kapitel gruppieren lassen, ein Vision-Modell schlägt die Seitenaufteilung vor, du änderst was dir nicht gefällt und lädst druckfertige CMYK-PDFs für Buch und Cover herunter. Ich habe diesen Herbst zwei Fotobücher damit gemacht und bin super happy mit dem Ergebnis.

  Unter der Haube: Elixir, Phoenix LiveView, Postgres, Oban, Bunny Magic Containers und ein Vision-Modell über OpenRouter.

  Ich stelle das jetzt einfach mal kostenlos für alle raus, ohne Account. Heutzutage ist es eh viel zu schwer, Aufmerksamkeit auf Nebenprojekte zu bekommen und damit Geld zu verdienen. Vielleicht hilft es dem einen oder der anderen, die auch Fotobücher machen.

  Ausprobieren: https://www.clickclickbook.com
  Die lange Version: https://www.v01.io/de/posts/2026/12/clickclickbook/
  Die englische Version: https://www.v01.io/posts/2026/12/clickclickbook/
---

Ich mache seit zehn Jahren Fotobücher. Eins von jedem großen Urlaub und eins von jedem Jahr.

Irgendwann habe ich aufgehört, die üblichen Fotobuch-Tools wie CEWE zu nutzen. Sie sind schlicht zu teuer. Bei jedem einzelnen Exemplar bezahlst du deren Software und Marge mit.

Bei einer richtigen Druckerei bezahlst du nur für den Druck. Vor allem, wenn du mehrere Exemplare druckst, etwa für Familie oder Freund:innen, geht der Preis pro Buch enorm runter.

Also hatte ich jahrelang meine eigenen Skripte. Die erste Version importierte direkt aus Google Fotos in React. Später kam eine Version in Hugo, dann eine in Elixir. Das hat für mich funktioniert, und nur für mich.

Dieses Jahr, mit dem Fortschritt der Vision-Modelle, habe ich es als Web-App neu gedacht: [clickclickbook](https://www.clickclickbook.com/). Ordner mit Fotos hochladen, automatisch nach Tagen oder Monaten gruppieren lassen, ein Modell schlägt vor, wie die Bilder auf die Seiten passen, du feilst nach und lädst druckfertige PDFs herunter.

Ich habe diesen Herbst zwei Fotobücher damit gemacht und bin super happy mit dem Ergebnis. Jetzt stelle ich es einfach mal allen zur Verfügung, kostenlos. Ich will dafür kein Geld. Heutzutage ist es ohnehin viel zu schwer, Aufmerksamkeit auf Nebenprojekte zu bekommen und damit Geld zu verdienen. Aber vielleicht hilft es dem einen oder der anderen, die auch Fotobücher machen.

## Was es macht

Alles beginnt mit deiner E-Mail-Adresse. Du bekommst einen Link und ein Passwort, ohne Account und ohne App zum Installieren. Die Screenshots unten zeigen die öffentlichen Fotos von unserer [Mexiko-Reise]({{< relref "/posts/2026/08/mexico/" >}}).

- **Bis zu 5 GB Originale hochladen.** Deine Dateien bleiben unverändert inklusive aller EXIF-Daten, und du kannst sie jederzeit als ZIP herunterladen. Freund:innen scannen auf dem Handy einen QR-Code und laden ihre Fotos dazu, ganz ohne Passwort.

![Die Upload-Ansicht mit 130 Fotos von unserer Mexiko-Reise](upload.webp)

- **Automatische Kapitel.** clickclickbook hält deine Fotos chronologisch nach Aufnahmezeit und teilt sie automatisch in Kapitel auf: nach Tagen (**Travel diary**), nach Monaten (**Yearbook**) oder **Free** für eigene Gruppen. Fotos zwischen Kapiteln verschieben, bestätigen, fertig.

![Die Kapitel-Ansicht mit automatischer Aufteilung nach Tagen](chapters.webp)

- **Seitenvorschläge von einem Vision-Modell.** Sobald du die Kapitel bestätigst, schaut sich Folio (der Layout-Assistent) die Fotos und Zeitstempel pro Kapitel an und schlägt vor, welche Bilder zusammen auf eine Seite gehören, plus Farbvorschläge fürs Cover. Das Modell schlägt nur vor: Es löscht nie ein Foto und bringt nie die Reihenfolge durcheinander.
- **Volle Kontrolle im Editor.** Templates tauschen, Layouts spiegeln, Bildausschnitte wählen (ohne die Originale anzufassen), Text- oder Kapitelseiten ergänzen und das Cover gestalten.

![Die Design-Ansicht mit Folios Layout-Vorschlag und der Vorlagen-Auswahl](design.webp)

- **Zusammen bearbeiten, live.** Teile Link und Passwort mit Familie oder Reisegruppe. Alle arbeiten gleichzeitig am selben Buch, jede Änderung erscheint sofort bei allen, und Rückgängig funktioniert über alle Ansichten hinweg.
- **Druckfertige PDFs für jede Druckerei.** Du bekommst getrennte PDFs für Buch und Cover, jeweils als RGB und CMYK (`PDF/X-1a:2001`), im Format A4 quer (297 x 210 mm). clickclickbook setzt den Anschnitt innen (3 mm) und am Cover (15 mm), berechnet die Rückenbreite aus deiner Seitenzahl und füllt das Buch auf ein Vielfaches von vier Seiten auf. Vor dem Download prüft die Druckseite Seitenzahl, leere Felder, starke Zuschnitte und Duplikate. (Auf genau diese Seite habe ich auch meinen [UI-Hillclimb]({{< relref path="/posts/2026/11/ai-ui-hillclimb/" lang="en" >}}) losgelassen.)

![Die Druckansicht mit Prüfungen, CMYK- und RGB-Downloads sowie Druckdaten](print.webp)

Die Standardmaße für Cover und Rückenbreite passen zum A4-Querformat-Hardcover von WIRmachenDRUCK, inklusive optionalem Affiliate-Link zum gleichen Preis für dich. Du kannst die PDFs aber bei jeder Druckerei abgeben, die PDF-Fotobücher annimmt.

## Was es nicht ist

Es gibt keine Nutzerkonten, keine Abos und keine Bindung an eine Druckerei.

Es gibt keine Cliparts, keine Sticker und keinen Theme-Shop. Du bekommst ein sauberes Format (A4 quer), Lato als Schrift und eine kleine Auswahl an Vorlagen, die im Druck funktionieren.

Es gibt keinen mobilen Editor. Ein Fotobuch gestaltet man im Desktop-Browser. Nur der Upload-Link für Freund:innen ist fürs Handy gemacht.

Ein Album bleibt 100 Tage online. In den letzten 30 Tagen kannst du es kostenlos um weitere 100 Tage verlängern, so oft du willst, oder jederzeit löschen.

Ein Produkt ist fertig, wenn man nichts mehr wegnehmen kann.

## Warum Elixir und ein Vision-Modell

Mehrere Leute, die gleichzeitig am selben Buch arbeiten: Genau dafür wurde die BEAM gemacht. Jede Bearbeitung läuft als Befehl unter einem Lock der Reihe nach durch und wird an alle offenen Browser verteilt.

Die App läuft auf Phoenix und LiveView, mit Postgres für den Zustand, Bunny Storage für die Originale und Oban für alles, was länger als einen Klick dauert: Bildgrößen, Layout-Vorschläge und das PDF-Rendering mit Headless Chrome und Ghostscript. Web und Worker laufen auf Bunny Magic Containers.

Für die Layout-Vorschläge schickt der Worker kleine Vorschaubilder und Aufnahmezeiten (keine Dateinamen, keinen Text) über OpenRouter an ein Vision-Modell und bekommt eine Seitenzuordnung als JSON mit festem Schema zurück. Wenn das Modell nicht erreichbar oder über Budget ist, übernimmt ein lokaler Fallback, sodass niemand warten muss.

## Probier es aus

Schau auf [www.clickclickbook.com](https://www.clickclickbook.com/) vorbei (auf der Startseite gibt es auch ein 42-Sekunden-Video), oder geh direkt auf [make.clickclickbook.com](https://make.clickclickbook.com/) und starte ein Buch mit deiner E-Mail-Adresse.

Es ist kostenlos. Du bezahlst nur die Druckerei deiner Wahl.

Wie machst du deine Fotobücher, und bei welcher Druckerei lässt du drucken?
