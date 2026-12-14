---
title: "53 Fake-Bewerbungen in einer Ausschreibung: Was die PDF-Forensik zeigte"
date: 2026-12-09
categories: ["Remote"]
image: preview.png
linkedin: |
  Nach meinem Artikel über nordkoreanische Remote-Job-Scammer hat sich eine ZDF-Produktionsfirma für eine Reportage gemeldet.

  Statt nur fünf Beispiele aus dem Bauch herauszusuchen, habe ich alle 186 abgelehnten Bewerbungen (369 Dateien) unserer Elixir-Ausschreibung exportiert und von einem AI-Agenten forensisch auswerten lassen.

  53 von 186 Bewerbungen (28,5 %) waren hochwahrscheinlich Fake. 41 davon stammen aus nur 8 Betreiber-Clustern, und 7 meiner 11 Erstgespräche standen auf dieser Liste. Sechs "unabhängige" EU-Entwickler:innen haben ihre CVs sogar innerhalb von 3 Minuten und 36 Sekunden im selben Template erzeugt.

  Ich habe alle technischen Muster vollständig anonymisiert aufgeschrieben, damit du sie erkennst, bevor du 45 Minuten Call-Zeit verbrennst.

  Deutsch: https://www.v01.io/de/posts/2026/12/scammer-cv-forensics/
  Englisch: https://www.v01.io/posts/2026/12/scammer-cv-forensics/
---

Nachdem ich [How to Spot North Korean Scammers When Hiring EU Remote Developers]({{< relref path="/posts/2025/11/north-korea-scammers/" lang="en" >}}) veröffentlicht hatte, meldete sich eine ZDF-Produktionsfirma für eine Reportage bei mir.

Der erste Artikel war eine Entdeckung aus dem Bauchgefühl und einer Handvoll merkwürdiger Erstgespräche. Für die Reportage wollte ich belastbare Zahlen statt fünf ausgewählter Anekdoten.

Also exportierte ich alle **186 abgelehnten Bewerbungen** (369 Dateien) aus unserer Ausschreibung für Senior Fullstack Engineers (Elixir/Phoenix) bei join.com und ließ einen AI-Agenten den kompletten Datensatz forensisch auswerten.

Das Ergebnis hat selbst mich überrascht.

- **53 von 186 Bewerbungen (28,5 %)** waren hochwahrscheinlich Fake, verteilt auf 50 verschiedene Identitäten (drei bewarben sich zweimal mit unterschiedlichen E-Mail-Adressen).
- **41 dieser 53 Fälle** ließen sich über gemeinsame PDF-Metadaten, Zeitstempel im Sekundentakt, geklonten Text oder geteilte Telefonnummern direkt **8 Betreiber-Clustern** zuordnen.
- **7 von 11 Kandidat:innen**, die es bei mir ins Erstgespräch geschafft hatten, standen auf dieser Liste.

![Manuelles Screening im Vergleich zur PDF-Forensik über 186 abgelehnte Bewerbungen: 53 hochwahrscheinliche Fakes, 41 in 8 Clustern, 7 von 11 Erstgesprächen, 0 von 53 mit GitHub](preview.png)

## Die Zahlen auf einen Blick

| Kennzahl | Wert |
|---|---|
| Ausgewertete abgelehnte Bewerbungen (join.com) | 186 (369 Dateien) |
| Hochwahrscheinliche Fake-Bewerbungen | **53 (28,5 %, 50 Identitäten)** |
| Direkt 8 Betreiber-Clustern zuordenbar | **41 von 53** |
| Im Erstgespräch / No-Show bei mir | **7 von 11** |
| Kein GitHub-Account und kein eigener Blog | **53 von 53 (100 %)** |
| Brandneues LinkedIn-Profil (Hex-Suffix Ende 2025) | **35 von 53 (66 %)** |
| Seltenes Ausschreibungs-Keyword `daisyUI` im CV | **32 von 53 (60 %)** |
| US-Letter-PDF (`612 x 792 pt`) trotz EU-Standort | **27 von 53 (51 %)** |
| E-Mail-Adresse bei `@outlook.com` | **25 von 53 (47 %)** |
| Seltenes Prozess-Keyword `Shape Up` im CV | **15 von 53 (28 %)** |
| Erstellt mit chinesischem `WPS Writer` / `WPS 文字` | **14 von 53 (26 %)** |

## Warum hier keine Namen stehen

In diesem Artikel stehen bewusst keine Bewerbernamen, E-Mail-Adressen, Telefonnummern oder LinkedIn-URLs.

Die Auswertung dokumentiert technische Muster und begründete Verdachtsfälle, keine juristischen Urteile. Außerdem können einzelne Profile reale Identitäten missbrauchen. Für andere Hiring-Teams zählen die Muster, nicht einzelne Namen.

Ein technischer Hinweis zur Datengrundlage: join.com benennt Dateien beim Export teilweise um oder nummeriert sie durch, deshalb beweisen Dateinamen allein nichts. Die Inhalte und die internen PDF-Metadaten (Autor, Erstellprogramm, Zeitzone, Seitenformat, eingebettete Links) sind dagegen unverändert original.

## Ebene 1: Was in den PDF-Metadaten steckt

Einzeln betrachtet überstehen die meisten dieser Lebensläufe einen schnellen menschlichen Blick. Legt man alle 369 PDFs nebeneinander, zeigt sich ein industrieller Betrieb.

![Schema anonymisierter Forensik-Signale in einem Fake-EU-Lebenslauf: versteckter mailto-Link auf eine andere Persona, chinesisches WPS Office und geteilter Autor, Zeitzone UTC+08:00 und US-Letter-Format](pdf-metadata-anatomy.png)

### Das 3-Minuten-Fließband

Am Morgen des 4. November 2025 erzeugten sechs "unabhängige" EU-Entwickler:innen aus Polen und Finnland ihre Lebensläufe zwischen `08:35:30` und `08:39:06 UTC` - innerhalb von **3 Minuten und 36 Sekunden**.

Jede Datei kam aus demselben `Chrome/141`-Template unter Windows (`Skia/PDF m141`) mit identischem Layout und identischen Formulierungen. Zwei der "finnischen" Bewerber teilten sich im CV exakt dieselbe finnische Telefonnummer. Drei der sechs schafften es bei mir ins Erstgespräch.

Zwölf Minuten später erzeugten zwei dieser Erstgesprächs-Kandidaten ihre Anschreiben **19 Sekunden nacheinander** (`08:51:35` und `08:51:54 UTC`) in derselben Browser-Engine.

![Anonymisierte Timeline von Cluster B am 4. November 2025: sechs Lebensläufe innerhalb von 3 Minuten 36 Sekunden, geteilte Telefonnummer zwischen #1 und #2, drei Erstgespräche und zwei Anschreiben im Abstand von 19 Sekunden](batch-timeline.png)

### Geteilte Autoren, chinesisches Office und Skript-PDFs

Weitere Cluster hinterließen klare Fingerabdrücke in den PDF-Metadaten:

- **PDF-Autor `Orion` + `WPS Writer`:** 9 Bewerbungen (8 Identitäten) aus Polen, Rumänien und Finnland stammten von demselben Autoren-Eintrag und der chinesischen Office-Suite.
- **PDF-Autor `aaa` / `AAA`:** 5 Bewerbungen aus Polen, Belgien und Finnland, darunter genau das Profil mit vier Top-Beratungen und Oxford, das ich im ersten Artikel erwähnt hatte.
- **Zu 80,7 % geklonter CV aus chinesischem `WPS 文字`:** Zwei Bewerbungen aus "Österreich" und der "Slowakei" teilten 80,7 % identischen Text und den Autor `Administrator`. Ein Dokumentensatz trug die chinesische Sprachkennung `WPS 文字`.
- **Programmatische Python-PDFs:** 4 Bewerbungen kamen aus der Python-Bibliothek `ReportLab PDF Library` (`author: (anonymous)`), alle mit `@outlook.com`, polnischen Nummern, fettgedruckten Ausschreibungs-Keywords und exakt `60.000 EUR` Gehaltswunsch.
- **Druckläufe im Stundentakt:** 3 "polnische" CVs wurden im Abstand von rund einer Stunde (`12:53`, `14:05`, `15:05`, Zeitzone `-08:00`) über `Foxit Reader PDF Printer 7.0.1.831` gedruckt, alle mit identischem Startdatum und erfundenen Elixir-Zertifikaten.

### Zeitzonen und Papierformat

In Europa nutzen Textprogramme standardmäßig DIN A4 (`595 x 842 pt`). **51 % der auffälligen EU-Bewerbungen** kamen im US-Letter-Format (`612 x 792 pt`).

Mehrere "polnische" PDFs trugen Erstellungs-Zeitstempel in **UTC `+08:00`** (China Standard Time), daneben tauchten `+06:00` und `+05:30` auf. Zwei Doppelbewerber im `+08:00`-Cluster teilten sich sogar dieselben Arbeitgeber und dieselbe Telefonnummer, einmal mit `+49` und einmal mit `+48`.

Dann sah ich in meinen Kalender. Alle 7 Erstgespräche und No-Shows in meinem Kalender lagen zwischen **09:00 und 13:45 Uhr MEZ**. Das entspricht 16:00 bis 21:45 Uhr in China und 17:00 bis 22:45 Uhr in Pjöngjang.

### Versteckte `mailto:`-Leaks

Zwei Bewerber änderten die sichtbare E-Mail-Adresse in ihrer Google-Docs- oder Word-Vorlage, vergaßen aber den anklickbaren Hyperlink dahinter.

Auf dem Bildschirm stand die E-Mail des Bewerbers. In der `/URI`-Annotation des PDFs zeigte der `mailto:`-Link noch auf eine völlig andere Fake-Persona. Einer dieser beiden saß bei mir im Erstgespräch.

Ein dritter Bewerber übersprang das Bearbeiten der Vorlage gleich komplett und lud unter seinem Namen schlicht den Lebenslauf einer anderen Fake-Identität hoch.

## Ebene 2: KI-Abdruck und der 10-Sekunden-Check

Auch ohne Blick in die PDF-Metadaten fällt der Text schnell auseinander, sobald man weiß, worauf man achten muss.

### Ungewollte Honeypots und vergessene Prompts

Unsere Ausschreibung enthielt einige eher seltene Details: `daisyUI`, `Shape Up`, `data separation`, `key management`, `developer happiness` und `pragmatism with craftsmanship`. Echte Senior-Elixir-Entwickler:innen führen diese Kombination fast nie im Lebenslauf auf.

Unter den 53 auffälligen Profilen nannten **60 % `daisyUI`** und **28 % `Shape Up`**, oft sogar fettgedruckt mitten in den Projektbeschreibungen.

Einige Betreiber vergaßen, den KI-Output vor dem Export aufzuräumen:

- In einem CV stand buchstäblich die Zeile `Keywords from Job Description: Elixir, Phoenix, LiveView, TailwindCSS, daisyUI, encryption, key management, data privacy, GDPR`.
- Ein Anschreiben begann wörtlich mit `Paragraph 1 - Problem:`, und im zugehörigen Lebenslauf stand direkt hinter einer polnischen Stadt ein chinesisches Vollbreiten-Komma (`，`).
- Ein Erstgesprächs-Kandidat ließ KI-Weichmacher unredigiert stehen: `Azure-like key rotation patterns (conceptual)` und `Shape Up-like`.

### Halluzinierte Firma-Produkt-Kombinationen

Wenn ein Betreiber ein LLM bittet, einen Fake-CV auf eine Healthcare-SaaS-Stelle zuzuschneiden, behält das Modell echte Firmennamen bei und dichtet diesen Firmen schlicht Produkte aus der Ziel-Domäne an.

Ein 10-Sekunden-Check im Browser reicht. Echte Beispiele aus unseren Erstgesprächen und der Bewerbungssichtung:

- Senior-Care-Software in Elixir bei **Amazon**, plus ein erfundenes **"Google CareConnect"**
- Eine Patientenplattform bei **Workiz** (ein CRM für Handwerks- und Schlüsseldienste)
- Ein Krankenhaus-EHR mit HL7/FHIR in Elixir bei **DevCycle** (ein Feature-Flag-Tool)
- Eine Privacy-Finanzplattform bei **F-Secure** (ein Antivirus-Hersteller)
- Patientenformulare bei **Bunnyshell** (ein DevOps-Tool)
- Erfundene Zertifikate der **"Elixir Foundation"**, **"Elixir Association"** und **"Elixir Academy"**

### Ostasiatische Unis bei europäischen Namen

Viele polnische, rumänische und finnische Profile nannten Abschlüsse an der University of Tokyo, HKUST, NTU Singapur, National Taiwan University, Nanzan University, Zhejiang University oder National University of Mongolia.

Dieses Detail ist kein Zufall. Es liefert eine vorweggenommene Erklärung dafür, warum im Video-Call ein ostasiatisches Gesicht unter polnischem oder finnischem Namen erscheint.

## Ebene 3: Plattform- und Screening-Muster

Drei weitere Signale fielen schon in den Screening-Daten auf, noch bevor jemand ein PDF öffnete.

- **Null Entwickler-Footprint:** Alle **53 von 53** hatten weder einen GitHub-Account noch einen eigenen Blog.
- **Brandneue LinkedIn-Profile:** **35 von 53 (66 %)** nutzten Standard-LinkedIn-URLs mit Hex-Endungen zwischen `36x` und `3ax`. Diese hinteren Hex-Zeichen steigen bei LinkedIn chronologisch an und verweisen direkt auf neu angelegte Accounts aus dem späten Jahr 2025. Mehrere Bewerber führten sogar zwei verschiedene frische LinkedIn-URLs in join.com und im eigenen CV.
- **Unstimmige Screening-Antworten:** Fast alle boten einen Sofortstart innerhalb von 0 bis 6 Tagen an, trotz angeblich laufender EU-Festanstellung ohne Kündigungsfrist. Etliche trugen statt des Jahresgehalts eine Monatsrate (`4.500` bis `6.000 EUR`) ins Feld für die Jahresvergütung ein.

## Was das fürs Hiring heißt (ohne in Vorurteile zu kippen)

Bevor jemand daraus einen starren Filter baut, ist eine Warnung wichtiger als jeder technische Check: **Kein einzelnes Signal beweist etwas.**

Echte europäische Entwickler:innen können aus Versehen US Letter aus Google Docs exportieren, kein öffentliches GitHub pflegen, Outlook nutzen oder in Tokio studiert haben. Wer nach einem einzelnen Merkmal aussortiert, produziert False Positives und verstärkt Vorurteile.

Belastbar wird das Bild erst, wenn mehrere unabhängige Signale zusammenkommen: ein frisches LinkedIn-Profil plus chinesische PDF-Metadaten plus halluziniertes Arbeitgeber-Produkt plus wörtliche Spiegelung der Ausschreibung.

Wenn du aktuell Remote-Entwickler:innen suchst, spart ein Zwei-Minuten-Check vor dem 45-Minuten-Call viel Zeit:

- **Beobachte 1 bis 2 seltene Details deiner eigenen Ausschreibung.** Wörtliche, fettgedruckte Spiegelung ungewöhnlicher Stack- oder Prozessbegriffe ist das schnellste Warnsignal.
- **Mach den 10-Sekunden-Check Firma gegen Produkt.** Greif dir einen genannten Arbeitgeber heraus und prüf kurz, ob diese Firma überhaupt etwas baut, das zur beschriebenen Domäne passt.
- **Wenn dir etwas komisch vorkommt, prüf die PDF-Metadaten.** Achte auf Erstellprogramm, Autor, Zeitzone, Seitenformat und versteckte `mailto:`-Links. Bei auffälligen Wellen lohnt sich der Blick über mehrere Bewerbungen gleichzeitig.
- **Schau auf das Alter des LinkedIn-Profils und den öffentlichen Footprint.** Ein brandneuer Account ohne Code, Vorträge oder Beiträge bei angeblich acht Jahren Senior-Erfahrung verdient eine genauere Prüfung vor dem Erstgespräch.

Im ersten Artikel schrieb ich, dass mir ein Interview lieber ist, bei dem zwischendurch ein Kind reinplatzt, weil die Kita zu hat. Nach 369 geprüften Dateien gilt das erst recht. Auf dem Papier wirken die Fakes makellos, bis man in das PDF schaut.

Wie prüfst du aktuell Remote-Bewerbungen im Engineering, und hast du schon einmal die Metadaten deiner eigenen Pipeline angeschaut?
