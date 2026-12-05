---
title: "vocalhost, eine Mac-App, die Gespräche lokal aufnimmt und transkribiert"
date: 2026-12-05
draft: true
categories: ["Shipped"]
image: preview.png
linkedin: |
  Ich wollte Gespräche auf meinem Mac aufnehmen und danach ein sauberes Transkript haben. Ohne Bot im Meeting, ohne Cloud-Upload und ohne Abo.

  Jedes Tool, das ich ausprobiert habe, war entweder ein Notetaker-Bot, der jeden Call unangenehm macht, oder eine überladene Suite mit Account, KI-Zusammenfassungen, Kalender-Sync und virtuellen Audiotreibern. Ich wollte einfach eine schlichte App, die macht, was sie verspricht.

  Also habe ich vocalhost gebaut (localhost für die eigene Stimme). Die App nimmt dein Mikrofon und den Systemton auf getrennten Spuren auf und transkribiert beides offline mit einem mitgelieferten Whisper-Modell.

  Unter der Haube: natives Swift, ScreenCaptureKit, AVAudioEngine und WhisperKit auf CoreML. In der Sandbox, ganz ohne Netzwerk-Berechtigung.

  Die öffentliche Beta läuft auf TestFlight (die Prüfung für den Mac App Store läuft). Link im ersten Kommentar.

  TestFlight: https://testflight.apple.com/join/n1W2tb1r
  Die lange Version: https://www.v01.io/de/posts/2026/12/vocalhost/
---

Ich führe viele Gespräche, in denen ich zuhören will statt mitzutippen. Hinterher möchte ich nachlesen können, was gesagt wurde, ohne mich auf halbe Notizen zu verlassen.

Also habe ich eine Mac-App gesucht, die einen Call aufnimmt und mir ein Transkript gibt. Nichts Aufgeblasenes. Einfach eine App, die macht, was sie verspricht.

## Warum?

Jedes Tool, das ich gefunden habe, fiel in eine von zwei Kategorien.

Die erste schickt einen Notetaker-Bot in dein Meeting. Plötzlich starren alle im Call auf "Klaus's AI Notetaker", jedes Wort landet in irgendeiner Cloud, und du zahlst dafür jeden Monat ein Abo.

Die zweite läuft zwar auf dem Mac, will aber gleich deine ganze Arbeitswoche verwalten: Accounts, Kalender-Sync, KI-Zusammenfassungen, Aufgabenlisten, Workspaces und oft noch einen virtuellen Audiotreiber, den du erst installieren und einrichten musst. Ich wollte keine Meeting-Plattform. Ich wollte einen Aufnahmeknopf und eine Textdatei.

Also habe ich getan, was ich schon bei [Texttile]({{< relref "/posts/2026/08/texttile/" >}}) und [SMB Olek]({{< relref "/posts/2026/09/smb-olek/" >}}) getan habe. Ich hatte den Bedarf selbst und habe das kleine Ding gebaut, das ich haben wollte. Es heißt **vocalhost**, wie localhost für deine Stimme, weil nichts deinen Mac verlässt.

![vocalhost: lokaler Call-Recorder mit Transkription für macOS](preview.png)

## Was es macht

Ordner wählen, Aufnahme starten, nach dem Gespräch stoppen, Transkript lesen. Das ist die ganze App.

![Das Aufnahmefenster von vocalhost mit Mikrofonauswahl, Ausgabeformaten und Aufnahmeknopf](recorder.png)

- **Zwei Spuren auf einer Uhr:** vocalhost speichert dein Mikrofon (`You`) und den Systemton (`Others`) als getrennte Audiodateien. Beide Spuren laufen auf derselben Uhr, und Aussetzer werden als Stille geschrieben, damit Wiedergabe und Zeitstempel nie auseinanderlaufen.
- **Eingebaute Echounterdrückung:** Dein Mikrofon läuft über das macOS-Voice-Processing, dieselbe Echounterdrückung, die FaceTime nutzt. Selbst wenn ein Gespräch über Lautsprecher läuft, landen die anderen Stimmen nicht doppelt in deiner Spur. Falls macOS diese Kombination für ein Gerät ablehnt, fällt die App sauber auf das normale Mikrofon zurück und rät zu Kopfhörern.
- **Offline-Transkription mit Whisper:** Das Sprachmodell (`whisper-large-v3`, rund 630 MB) steckt direkt im App-Bundle. Sobald du die Aufnahme beendest, transkribiert es beide Spuren auf deinem Mac. Kein Server, kein API-Key, keine Internetverbindung.
- **Deutsch und Englisch im selben Gespräch:** vocalhost teilt jede Spur an Sprechpausen und erkennt die Sprache pro Abschnitt neu. Wenn ein Gespräch zwischen Deutsch und Englisch wechselt, bleibt jede Zeile in der richtigen Sprache.
- **Einfache Dateien in deinem Ordner:** Jede Aufnahme landet in einem Ordner mit Datum, Wochentag und Uhrzeit (zum Beispiel `2026-12-05 Sa 14-30/`). Jede Datei darin trägt denselben Zeitstempel (`me.m4a`, `other.m4a`, `transcript.md`), sodass sie auch einzeln wiedererkennbar bleibt. Neben Markdown speichert die App auf Wunsch reinen Text mit Millisekunden-Timecodes oder JSON. Wenn du nur den Text brauchst, löscht ein Haken die Audiodateien automatisch, sobald ein Transkript mit Inhalt geschrieben wurde.
- **Bleibt im Hintergrund:** Ein einzelnes natives Fenster, ein Menüleisten-Symbol, das während der Aufnahme zum roten Punkt mit Timer wird, und ein Schutz vor versehentlichem Beenden mitten im Gespräch. Gespeicherte Ordner öffnest du später jederzeit wieder über `File > Open Recording`.

![Das Transkript-Fenster von vocalhost mit Sprecherzuordnung, Zeitstempeln, Kopieren und Im Finder zeigen](transcript.png)

Eine Sache ist mir wichtig: Aufnehmen braucht Einverständnis. Das Fenster erinnert dich vor dem Start daran, alle Teilnehmer:innen zu fragen, und bittet dich, das Einverständnis zu Beginn der Aufnahme noch einmal bestätigen zu lassen.

## Was es nicht ist

Kein Meeting-Bot. Kein Cloud-Speicher. Kein Account, kein Login, keine Analytics, kein Abo.

Es gibt keine Kalender-Integration, keine KI-Zusammenfassung, keine automatischen Aufgaben und keinen CRM-Sync. Du bekommst eine saubere Markdown-Datei in einem Ordner, den du kontrollierst. Wenn du diese Datei danach in ein anderes Tool oder ein LLM wirfst, ist das deine Entscheidung.

Ich habe die App für mich selbst gebaut, weil ich eine einfache App wollte, die ihren Job macht. Ein Produkt ist fertig, wenn man nichts mehr wegnehmen kann.

## Warum nativ für macOS

macOS 15 bringt die schwierigen Teile schon mit. `ScreenCaptureKit` greift den Systemton ab, ganz ohne zusätzliche Audiotreiber wie BlackHole. `AVAudioEngine` übernimmt Mikrofon und Echounterdrückung. WhisperKit lässt das gebündelte Modell über CoreML auf Apple Silicon laufen.

Beim ersten Start kompiliert CoreML das Modell einmal für die Neural Engine. Das dauert ein paar Minuten. macOS merkt sich das Ergebnis, danach startet die App in Sekunden.

Der schönste Nebeneffekt von nativ und Sandbox ist die Entitlements-Datei: vocalhost hat überhaupt keine Netzwerk-Berechtigung. Das Betriebssystem selbst stellt sicher, dass Audio und Transkripte auf deinem Rechner bleiben.

## Probier es aus

vocalhost ist als öffentliche Beta über [TestFlight](https://testflight.apple.com/join/n1W2tb1r) verfügbar. Version 0.1.0 liegt außerdem zur Prüfung für den Mac App Store vor (7 Euro einmalig, kein Abo).

Du brauchst einen Mac mit Apple Silicon und macOS 15 oder neuer. Hilfe und Datenschutz findest du auf der [vocalhost-Seite]({{< relref path="/pages/vocalhost" lang="de" >}}).

Wie hältst du wichtige Gespräche fest, ohne einen Bot in den Call einzuladen?
