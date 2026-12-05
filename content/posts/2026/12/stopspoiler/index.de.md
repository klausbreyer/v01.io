---
title: "StopSpoiler, eine iPhone-App, die Sport-News sperrt, bis du geschaut hast"
date: 2026-12-05
categories: ["Shipped"]
image: preview.png
linkedin: |
  Ich habe oft keine Zeit, Formel 1 direkt zu schauen. Schlimmer: Ich greife impulsiv zum Handy und gehe aus Gewohnheit meine Routine aus Newsseiten durch, bevor mein Kopf überhaupt nachkommt. Rennen gelaufen.

  Also habe ich StopSpoiler gebaut, eine kleine iPhone-App, mit der ich mich selbst davon abhalte. Sportart wählen, fertig. Sobald eine Session startet, blockiert Safari die gelisteten Seiten (und über Bildschirmzeit auf Wunsch auch einzelne Apps). Die Sperre bleibt aktiv, bis du geschaut hast und bewusst auf Freigeben tippst.

  Die Termine und Sperrlisten sind einfache JSON-Dateien auf GitHub, die die App direkt von dort lädt. Ich pflege eine Liste für die Formel 1, eine für die Bundesliga gibt es auch schon. Wer will, kann per Pull Request weitere Sportarten ergänzen.

  100% Open Source, natives Swift, kein Backend, kein Tracking.

  Code und Sportlisten: https://github.com/klausbreyer/stopspoiler
  Die lange Version: https://www.v01.io/de/posts/2026/12/stopspoiler/
---

Ich habe oft keine Zeit, Formel 1 direkt zu schauen. Am Rennwochenende hole ich Qualifying und Rennen meistens erst Stunden später nach, oder am Sonntagabend.

Das Problem ist meine eigene Gewohnheit. In einer freien Minute greife ich impulsiv zum Handy und gehe meine übliche Routine aus verschiedenen Newsseiten durch. Zwei Klicks später weiß ich, wer gewonnen hat.

Damit ich mich nicht selbst spoilere, habe ich mir eine kleine iPhone-App gebaut. Sie heißt [StopSpoiler](https://github.com/klausbreyer/stopspoiler) und ist Open Source.

![Zeitleiste mit aktiver Formel-1-Sperre sowie die Listen für Formel 1 und Bundesliga](screens.png)

## Was es macht

Du wählst deine Sportarten, den Rest übernimmt der Kalender.

- **Sperrt pünktlich zum Start:** Sobald ein Qualifying oder ein Rennen beginnt, blockiert der Safari-Inhaltsblocker von StopSpoiler die dazugehörigen Websites.
- **Optional auch für Apps:** Über die iOS-Bildschirmzeit sperrst du pro Sportart auf Wunsch auch einzelne installierte Apps.
- **Bleibt zu, bis du freigibst:** Eine Sperre läuft nicht einfach nach Zeit ab. Sie bleibt aktiv, bis du das Event gesehen hast und auf Freigeben tippst. Teilen sich zwei aktive Sessions eine Website oder App, bleibt sie bis zur letzten Freigabe gesperrt.
- **Bleibt auf deinem iPhone:** Deine App-Auswahl, aktiven Sperren und Freigaben verlassen das Gerät nicht. Kein Account, kein Server, kein Tracking.

## Offene Listen auf GitHub

Für Spielpläne und Sperrlisten wollte ich kein eigenes Backend betreiben. Jede Sportart ist eine eigene JSON-Datei im Repository mit ihren blockierten Domains und den Startzeiten.

- **Formel 1:** Pflege ich selbst, mit Grand-Prix-Qualifying und Hauptrennen (`sky.de`, `the-race.com`).
- **Fußball, Bundesliga:** Die angesetzten Anstoßzeiten (`sky.de`, `kicker.de`).

Die App lädt `Catalog/index.json` und die einzelnen Sportlisten direkt von GitHub. Zum Aktualisieren ziehst du die Zeitleiste nach unten. Beim ersten Start ohne Netz greifen die mitgelieferten Listen.

Dir fehlt MotoGP oder die Champions League? Jede:r kann eine neue Sportart als JSON-Datei unter `Catalog/sports/` anlegen, ihre ID in `Catalog/index.json` eintragen und einen Pull Request stellen.

## Probier es aus

Der Code und die Sportlisten liegen unter der MIT-Lizenz auf [github.com/klausbreyer/stopspoiler](https://github.com/klausbreyer/stopspoiler). Repository klonen, `StopSpoiler.xcodeproj` in Xcode öffnen und auf ein iPhone ab iOS 17 laden.

Bei welcher Sportart spoilerst du dich regelmäßig selbst?
