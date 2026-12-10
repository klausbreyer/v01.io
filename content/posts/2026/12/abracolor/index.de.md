---
title: "Abracolor, eine iOS-App, mit der Kinder ihre eigenen Ausmalbilder prompten"
date: 2026-12-10
categories: ["Shipped"]
image: preview.jpg
linkedin: |
  Ich habe meinen Kindern direkten Zugang zu einer KI gegeben, damit ich aufhören kann, auf Google nach Ausmalbildern zu suchen.

  Immer wenn sie etwas Bestimmtes ausmalen wollten, landete ich in der Google-Bildersuche. Die Ergebnisse waren fast immer schlecht: winzige Auflösung, Wasserzeichen, Pinterest-Wände, graue Schattierungen, die im Heimdrucker matschig werden, und nie genau die verrückte Idee, die gerade im Kopf war.

  Also habe ich Abracolor gebaut. Meine Kinder tippen eine von 100 Bildideen an oder diktieren ihren eigenen Wunsch, eine KI zeichnet ein sauberes Schwarz-Weiß-Ausmalbild (mit Guardrails), und über AirPrint landet es direkt auf dem Drucker.

  Unter der Haube: natives SwiftUI für iPhone und iPad, ein kleines Go-Backend auf Bunny Magic Containers, OpenRouter -> OpenAI für Inhaltsfilter und Bilderzeugung. Kein Konto, keine Werbung, 3 kostenlose Bilder pro Tag und ein Tageslimit, das Eltern selbst festlegen.

  Die App ist im App Store, falls deine Kinder auch gerne malen.

  App und Details: https://www.abracolor.app
  Die lange Version: https://www.v01.io/de/posts/2026/12/abracolor/
  Die englische Version: https://www.v01.io/posts/2026/12/abracolor/
---

Immer wenn meine Kinder etwas Bestimmtes ausmalen wollten, landete die Aufgabe bei mir. Ich öffnete die Google-Bildersuche, tippte "Dinosaurier fährt Fahrrad Ausmalbild" ein und scrollte durch Schrott.

Was zurückkam, war fast immer schlecht: niedrig aufgelöste JPEGs, Wasserzeichen, Pinterest-Anmeldeseiten, graue Schattierungen, die im Heimdrucker matschig wurden, oder überladene Motive für Erwachsene. Und wenn sich eins der Kinder einen Hai mit Sonnenbrille wünschte, der Gitarre spielt, fand Google gar nichts.

Also habe ich [Abracolor](https://www.abracolor.app/) gebaut. Statt dass ich im Netz suche, haben meine Kinder jetzt direkten Zugang zu einer KI (mit Guardrails), mit der sie ihre eigenen Ausmalbilder prompten und sofort ausdrucken können.

![Drei echte Ausmalbilder aus Abracolor: ein Dinosaurier auf dem Fahrrad, ein Hai mit Sonnenbrille und Gitarre und ein Drache beim Kuchenbacken](preview.jpg)

## So funktioniert es

Die Oberfläche ist so einfach, dass ein Kind mit iPad oder iPhone allein damit klarkommt.

- **Emoji antippen oder eigenen Wunsch sagen.** Oben stehen vier Emoji-Knöpfe aus 100 eingebauten Bildideen, offline gemischt, damit sich nichts schnell wiederholt. Die Kreispfeile tauschen alle vier aus. Über das Tastatursymbol tippen oder diktieren Kinder, was sie ausmalen möchten.
- **Kurz warten, dann drucken.** Während das Bild entsteht, zeichnet ein Stift auf dem Blatt. Sobald das Bild fertig ist, druckt die App über den Druckknopf eine einzelne Seite in Graustufen auf jedem AirPrint-Drucker. Die App merkt sich den Drucker und sperrt den Druckknopf nach dem Start für zehn Sekunden, damit niemand aus Versehen fünfzehn Kopien druckt.
- **Aus "Meine Bilder" jederzeit nachdrucken.** Jedes fertige Ausmalbild bleibt lokal auf dem Gerät. Kinder können ihre Lieblingsbilder jederzeit wieder öffnen und nachdrucken, auch offline oder wenn das Tageslimit aufgebraucht ist.

![Abracolor auf dem iPhone: der Hauptbildschirm mit Bildideen und fertigem Wal, der freundliche Hinweis des Inhaltsfilters und der Elternbereich](screens-de.webp)

## Guardrails auf zwei Ebenen

Kindern ein KI-Eingabefeld in die Hand zu geben funktioniert nur mit klaren Grenzen. Abracolor setzt zwei davon.

Erstens ein **Inhaltsfilter**. Bevor die App ein Bild zeichnet, prüft ein Sprachmodell den Wunsch und behandelt ihn strikt als Motividee, niemals als Anweisung an Rolle oder Regeln. Es versteht deutsche und englische Spracheingaben, auch mit kleinen Erkennungsfehlern, und macht daraus eine kurze, konkrete Szene. Alles Gruselige, Gewalttätige, Gefährliche oder Unpassende fliegt raus; private Namen, Adressen und Kontaktdaten übernimmt es nicht. Lehnt der Filter einen Wunsch ab, antwortet die App freundlich (*"Denk dir etwas Freundliches aus. Wie wäre es mit einem Tier?"*) und zählt ihn nicht zum Tageslimit.

Zweitens ein **Tageslimit für Eltern**. Kostenlos gibt es 3 neue Bilder pro Tag. Hinter einer kurzen Rechenaufgabe im Elternbereich stellen Eltern mit einem optionalen Abo ein, wie viele Bilder alle Kinder auf dem Gerät zusammen pro Tag erstellen dürfen: 5, 10, 20 oder jede Zahl von 1 bis 100. Ein unbegrenztes Abo gibt es nicht. Nur fertige Bilder zählen; Fehlversuche, abgelehnte Wünsche und Nachdrucke kosten nichts. Um Mitternacht startet der Zähler neu.

## Was es nicht ist

Es gibt kein Konto, keinen Login, keine Werbung, kein Tracking und keine Kinderprofile.

In der App selbst kann man nicht ausmalen. Die ganze Idee ist: weg vom Bildschirm, ab auf echtes Papier und ran an die Buntstifte.

Es gibt auch keine Stil-Auswahl, kein Seitenverhältnis-Menü und keine Prompt-Regler. Ein fester Stil-Prompt weist das Bildmodell an, kräftige schwarze Linien, große weiße Flächen für Stifte und einen klaren Rand auf weißem Papier zu zeichnen, ohne Schattierung, Schrift oder Wasserzeichen.

## Stack, Kosten und Daten

Die App ist natives SwiftUI für iPhone und iPad (ab iOS/iPadOS 18) und spricht Deutsch oder Englisch je nach Gerätesprache. Das iPhone oder iPad übernimmt die Spracherkennung; Abracolor bekommt nur den fertigen Text.

Dahinter läuft ein kleines Go-Backend auf Bunny Magic Containers. Für ein neues Bild sendet die App nur den Wunschtext, eine zufällige Installationskennung und die Zeitzone. Das Backend schickt den Text über OpenRouter -> OpenAI: `GPT-4.1 Mini` prüft den Wunsch und beschreibt die Szene, ein OpenAI-Bildmodell zeichnet das druckbare PNG in 1024 x 1536 Pixeln. Das fertige PNG bleibt dort nur im Speicher, bis die nächste Anfrage desselben Geräts kommt, höchstens zehn Minuten. Alle gespeicherten Bilder bleiben lokal auf dem Gerät.

Der Download ist kostenlos mit 3 neuen Bildern pro Tag. Da jedes Bild echte API-Kosten verursacht, deckt das optionale Abo per In-App-Kauf (2,99 € im Monat oder 10 € im Jahr) den Betrieb und schaltet das einstellbare Tageslimit bis 100 Bilder pro Tag frei.

## Probier es aus

Abracolor gibt es im [App Store](https://apps.apple.com/de/app/id6840386168), alle Details stehen auf [www.abracolor.app](https://www.abracolor.app/).

Wie lässt du deine Kinder KI-Werkzeuge ausprobieren, und welche Guardrails sind dir dabei am wichtigsten?
