![mdVü|860](docs/img/welcome-banner.svg)

# mdVü — ein Markdown-Viewer für Windows

*[English version](README.md)*

**Lesen ist etwas anderes als Schreiben.** Wer schnell eine Notiz nachschlagen, eine Doku überfliegen oder eine per Mail erhaltene `.md`-Datei einfach nur *ansehen* will, braucht keinen Editor mit Plugins, Vault und Sync — sondern ein Programm, das sofort startet, die Datei anzeigt und wieder aus dem Weg ist.

Genau dafür ist mdVü gebaut.

**[Neueste Version herunterladen](https://github.com/m3repo/mdvu/releases/latest)** — kostenlos · Windows 10/11 · Installer, einzelne signierte `mdvu.exe` oder portables ZIP · [mehr auf der Website](https://smart-software-tools.com/de/mdvue/)

![Durchblättern eines Obsidian-Vaults in mdVü: Callouts, Bilder und Diagramme, jede Notiz sofort da](docs/img/mdvu-folder-walkthrough.gif)


## Was es anders macht

- **Schlank** — eine einzelne EXE unter 15 MB. Kein Framework, keine Laufzeitumgebung, keine Browser-Engine. In Sekunden ohne Admin-Rechte installiert — oder einfach irgendwohin kopieren und starten.
- **Schnell** — native Windows-Anwendung mit eigener Layout-Engine. Große Dokumente öffnen ohne spürbare Wartezeit; eine Druckvorschau über 100 Seiten steht in Sekunden.
- **Sparsam** — ein Bruchteil des Arbeitsspeichers Chromium-basierter Editoren, weil hier kein Chromium mitläuft.
- **Offline und ruhig** — mdVü bindet keine einzige Netzwerk-DLL ein. Keine Telemetrie, keine Update-Anfragen, keine Konten. Jedes Release wird [gegen eine Baseline seiner eigenen Importe geprüft](#datenschutz-und-sicherheit), bevor es signiert wird.
- **Echte Druck- und PDF-Ausgabe** — ein echtes Vektor-PDF mit kopierbarem Text, direkt erzeugt, ohne Umweg über Browser oder PDF-Druckertreiber.
- **Für Notizsammlungen gemacht** — einen ganzen Obsidian-Vault oder ein Git-Repository als Baum öffnen und mit den Pfeiltasten durchblättern; jede Notiz ist sofort da. Wikilinks, Bild-Embeds, Callouts und `==Markierungen==` funktionieren wie in Obsidian, `Strg+Umschalt+F` durchsucht alle Dateien.
- **Ergänzung, kein Ersatz** — Obsidian, Typora und VS Code bleiben fürs Schreiben zuständig. mdVü ist das Werkzeug für den schnellen Blick: im Explorer doppelklicken, lesen, fertig.

## Funktionen im Überblick

| | |
|---|---|
| **Formate** | GitHub-Flavoured Markdown, dazu Obsidian-Callouts, Wikilinks und Bild-Embeds — siehe [Markdown-Unterstützung](docs/markdown-support.de.md) |
| **Diagramme** | Kreis-, Balken-, Linien- und Sequenzdiagramme aus Mermaid-Codeblöcken — eine abgespeckte Teilmenge, nativ gezeichnet ohne JavaScript, scharf in Druck und PDF — siehe [Diagramme](docs/markdown-support.de.md#diagramme-mermaid-teilmenge) |
| **Ordneransicht** | Baum des aktuellen Ordners — oder des ganzen Obsidian-Vaults bzw. Git-Repositorys, zu dem er gehört — mit Live-Aktualisierung, farbigen Punkten für kürzlich geänderte Dateien, einer Seite je Ordner, Suche während der Eingabe (`Strg+F3`) und Blättern per Pfeiltasten. Schnell auch in Vaults mit Tausenden Notizen |
| **Tags** | Dateien und Ordner taggen, ohne sie zu ändern — eigene Tags liegen in mdVüs Einstellungen, Ordner-Tags gelten für alles darunter; Frontmatter-Tags zählen mit. Eine Tag-Zeile oben in jeder Notiz und Suche in Dateien nach Tag |
| **Notizen** | `Strg+M` sammelt Stellen, Passagen und Links in einer Seitenleiste, eigener Text kommt dazu; gemerkte Passagen bleiben in Dokumenten und PDFs hinterlegt, die Dateien selbst werden nie geändert — siehe [Notizen](docs/manual.de.md#notizen) |
| **Gliederung** | Alle Überschriften des Dokuments als Baum; ein Klick springt zur Stelle und lässt das Ziel kurz aufleuchten |
| **Navigation** | Vor/Zurück wie im Browser samt Verlaufsliste, klickbare Pfadleiste, funktionierende Links zwischen Dokumenten |
| **Druck & PDF** | Druckvorschau, natives PDF, automatisches Einpassen überbreiter Tabellen, Umbruch ohne verwaiste Zeilen |
| **Dunkelmodus** | Oberfläche und Dokument; Druck, Vorschau und PDF bleiben bewusst hell |
| **Eigenes Aussehen** | Eine `user.css` über den eingebauten Vorgaben — siehe [Anpassen per CSS](docs/css-customizing.de.md) |
| **Windows-Integration** | Drag & Drop, Kommandozeile, `.md`-Verknüpfung pro Benutzer (ohne Admin-Rechte) |
| **Automatisches Neuladen** | Die geöffnete Datei lädt sich selbst neu, wenn ein anderes Programm sie ändert — die Scrollposition bleibt |
| **Screenreader** | Erste Schritte: Ordneransicht und Gliederung lassen sich mit einem Screenreader bedienen (geprüft mit der Windows-Sprachausgabe); **Read in browser** (`Strg+Umschalt+B`) öffnet das Dokument als Webseite für den Screenreader. Volle Zugänglichkeit ist ein erklärtes Ziel — siehe [Screenreader](docs/manual.de.md#screenreader) |

![mdVü-Hauptfenster|620](docs/img/mdvu-screenshot-main-de.png)

## Dokumentation

| Dokument | Inhalt |
|---|---|
| [Handbuch](docs/manual.de.md) | Das ausführliche Handbuch: Dateien öffnen, Ordneransicht, Gliederung, Drucken, PDF, Dunkelmodus, Tastaturkürzel, Einstellungen |
| [Markdown-Unterstützung](docs/markdown-support.de.md) | Welche Syntax genau dargestellt wird — und was bewusst nicht |
| [Anpassen per CSS](docs/css-customizing.de.md) | Die unterstützte CSS-Teilmenge, die Stolpersteine und durchgerechnete Beispiele für die `user.css` |
| [Beispieldateien](samples/) | Markdown-Dateien zum Ausprobieren, darunter eine Schau des Syntax-Highlightings |
| [Änderungsverlauf](CHANGELOG.de.md) | Was sich von Version zu Version geändert hat |

Das Handbuch steckt außerdem im Programm: Taste `F1`. Es steht auch [online auf der Website](https://smart-software-tools.com/de/mdvue/manual/).

## Voraussetzungen

- Windows 10 oder 11, 64 Bit (ab 1.2 eine 64-Bit-Anwendung, bis 1.1 eine 32-Bit-Anwendung)
- Kein .NET, kein Visual-C++-Redistributable, kein WebView2 — die EXE bringt alles mit
- Rund 15 MB Plattenplatz

Die Einstellungen liegen unter `%APPDATA%\m3worksde\mdVu`, die einmalige Lizenz-Bestätigung unter `HKCU\Software\m3worksde\mdVu`. Sonst wird außerhalb des Programmordners nichts geschrieben; wer beides entfernt, entfernt jede Spur. Im [portablen Modus](docs/manual.de.md#portabel-nutzen) nicht einmal das — alles bleibt neben der EXE.

## Download

Releases werden auf der [Releases-Seite](https://github.com/m3repo/mdvu/releases/latest) veröffentlicht, alle code-signiert. `mdvu-<version>-setup.exe` installiert nur für den eigenen Benutzer, ohne Admin-Rechte, mit Startmenü-Eintrag und auf Wunsch der `.md`-Verknüpfung; deinstalliert wird unter *Einstellungen → Apps*. Lieber ohne Installation? Dann `mdvu.exe` nehmen, hinlegen wo es passt, starten. Für USB-Stick oder Werkzeugordner `mdvu-<version>-portable.zip` nehmen: damit bleiben Einstellungen, Favoriten und `user.css` im Programmordner ([Portabel nutzen](docs/manual.de.md#portabel-nutzen)). Zu jedem Release stehen der SHA-256-Hash der Datei und ein Link auf den zugehörigen VirusTotal-Report — damit lässt sich prüfen, ob das Heruntergeladene das hier Veröffentlichte ist.

Mit [Chocolatey](https://community.chocolatey.org/packages/mdvu): `choco install mdvu` installiert dasselbe signierte Setup ohne Rückfragen, `choco upgrade mdvu` hält es aktuell. Optional: `--params "'/NoAssociation /NoDocs /DesktopIcon'"`.

## Rückmeldungen

Das Programm wird kostenlos und „wie besehen“ („AS IS“) bereitgestellt — siehe [LICENSE](LICENSE.md).

Rückmeldungen sind willkommen: was sich falsch anfühlt, was fehlt, was kaputtgeht. Für alles Reproduzierbare bitte ein [Issue anlegen](https://github.com/m3repo/mdvu/issues) — dann sehen es andere mit. Für Absturzprotokolle (`mdvu.crash.log`, s. [Datenschutz und Sicherheit](#datenschutz-und-sicherheit)) oder Dinge, die nicht öffentlich stehen sollen, geht eine Mail an `mdView@outlook.de` (die Adresse stammt noch aus der Zeit vor der Umbenennung und funktioniert weiterhin).

## Datenschutz und Sicherheit

- **Kein Netzwerkzugriff.** mdVü enthält keinen HTTP-, Socket- oder Update-Code. Die Import-Tabelle der EXE wird vor jedem Release gegen eine versionierte Baseline geprüft — statische *und* Delay-Load-Tabelle —, zusätzlich wird das Binary als Text nach Netzwerk-DLL-Namen und COM-Kennungen durchsucht, damit auch eine per `LoadLibrary` nachgeladene Bibliothek auffiele.
- **Keine Telemetrie, keine Konten, keine Cloud.** Geöffnete Dokumente verlassen den Rechner nicht.
- **Signierte Releases.** Jede veröffentlichte EXE ist code-signiert und zeitgestempelt. Windows SmartScreen kann bei einem frisch veröffentlichten Build dennoch warnen, bis die Signatur Reputation aufgebaut hat — das ist eine Frage der Download-Zahl, nicht der Gültigkeit der Signatur.
- **Absturzberichte bleiben bei dir.** Bei einem schweren internen Fehler schreibt mdVü einen kurzen technischen Bericht (Fehlercode und Code-Adressen, keine Dokumentinhalte) nach `mdvu.crash.log` neben der EXE oder, ist dieser Ordner schreibgeschützt, in seinen Temp-Ordner. Verschickt wird nichts; ob du ihn mailst, entscheidest du.
- **Temporäre Dateien bleiben lokal.** Manche Funktionen brauchen Arbeitskopien, etwa das Lesen eines Dokuments im Browser. Sie liegen in `%TEMP%\{mdvu.exe}` — einem Ordner, den nur dein Windows-Konto lesen kann und den Windows jederzeit leeren darf.

## KI-Unterstützung

mdVü ist ein Ein-Personen-Projekt, und KI-Werkzeuge gehören zum täglichen Handwerkszeug — sie helfen bei Teilen des Quelltextes, bei Texten und bei einem Teil der Grafiken. Ausgeliefert wird nichts Ungelesenes: Die Entwurfsentscheidungen sind meine, und alles im Programm und in dieser Dokumentation ist von Hand geprüft und gepflegt.

## mdVü unterstützen

Wenn Ihnen mdVü gefällt, freue ich mich über einen ⭐ **Stern** für dieses Repository — oder empfehlen Sie es einem Freund oder Kollegen weiter. Das hilft dem Projekt sehr. Vielen Dank!

## Weitere Werkzeuge

mdVü gehört zu den [Smart Software Tools](https://smart-software-tools.com/de/) — auf der Website stehen die anderen Werkzeuge desselben Autors, etwa pdfMole und binMole.

## Lizenzen

Hier wohnen drei verschiedene Dinge unter einem Dach:

| Was | Lizenz |
|---|---|
| Das Programm (`mdvu.exe`) | Kostenlos, proprietär — [LICENSE](LICENSE.md) (enthält die Hinweise zu Komponenten Dritter) |
| Dokumentation in diesem Repository (`README*`, `docs/`) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.de) |
| Beispieldateien (`samples/`) | [MIT](https://opensource.org/licenses/MIT) — dürfen frei in eigene Projekte übernommen werden |

Der Quellcode von mdVü wird nicht veröffentlicht.

---

© 2026 Martin Niedergesäß
