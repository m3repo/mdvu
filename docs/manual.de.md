# mdVü — Handbuch

Markdown-Viewer für Windows · © 2026 Martin Niedergesäß · *[English version](manual.md)*

---

Dies ist das ausführliche Handbuch für alle, die das ganze Bild wollen — samt Installation, Einstellungen und Fehlersuche. Eine kürzere Fassung steckt im Programm selbst: Taste `F1`.

**Inhalt**

- [Warum ein Markdown-Viewer?](#warum-ein-markdown-viewer)
- [Installation und erster Start](#installation-und-erster-start)
- [Portabel nutzen](#portabel-nutzen)
- [Das Fenster im Überblick](#das-fenster-im-überblick)
- [Dateien öffnen](#dateien-öffnen)
- [PDF-Dateien](#pdf-dateien)
- [Sehen, was sich geändert hat](#sehen-was-sich-geändert-hat)
- [Ordneransicht und Suche](#ordneransicht-und-suche)
- [Gliederung](#gliederung)
- [Lesen mit der Tastatur](#lesen-mit-der-tastatur)
- [Favoriten](#favoriten)
- [Tags](#tags)
- [Pfadleiste, vor und zurück](#pfadleiste-vor-und-zurück)
- [Ansichten und Fenster](#ansichten-und-fenster)
- [Drucken und PDF](#drucken-und-pdf)
- [HTML-Datei nach Markdown wandeln](#html-datei-nach-markdown-wandeln)
- [Dunkelmodus](#dunkelmodus)
- [Frontmatter](#frontmatter)
- [Screenreader](#screenreader)
- [Darstellung anpassen](#darstellung-anpassen)
- [Einstellungen](#einstellungen)
- [Grenzen](#grenzen)
- [Tastaturkürzel](#tastaturkürzel)
- [Kommandozeile](#kommandozeile)
- [Fehlersuche](#fehlersuche)
- [Deinstallieren](#deinstallieren)

## Warum ein Markdown-Viewer?

Es gibt hervorragende Markdown-*Editoren* — Obsidian, Typora, VS Code und viele mehr. Warum also noch ein Viewer?

Weil Lesen etwas anderes ist als Schreiben. Wer schnell eine Notiz nachschlagen, eine Doku überfliegen oder eine per Mail erhaltene `.md`-Datei einfach nur *ansehen* will, braucht keinen Editor mit Plugins, Vault und Sync — sondern ein Programm, das sofort startet, die Datei anzeigt und wieder aus dem Weg ist.

mdVü ist genau dafür gebaut:

- **Schlank:** eine einzelne EXE unter 15 MB, keine Installation von Frameworks oder Laufzeitumgebungen.
- **Schnell:** native Windows-Anwendung mit eigener Render-Engine. Auch große Dokumente öffnen ohne spürbare Wartezeit.
- **Sparsam:** benötigt nur einen Bruchteil des Arbeitsspeichers Chromium-basierter Editoren, die für jedes Fenster einen kompletten Browser mitbringen.
- **Ergänzung, kein Ersatz:** mdVü will Obsidian & Co. nicht verdrängen. Es ist das Werkzeug für den schnellen Blick — Datei im Explorer doppelklicken, lesen, fertig. Der Editor bleibt fürs Schreiben zuständig.

## Installation und erster Start

Jedes Release auf der [Releases-Seite](https://github.com/m3repo/mdvu/releases/latest) gibt es in drei Formen, alle code-signiert:

- **`mdvu-<version>-setup.exe`** — der Installer. Er installiert nur für Ihren Windows-Benutzer, ohne Admin-Rechte, nach `%LOCALAPPDATA%\Programs\mdVu` und legt einen Startmenü-Eintrag und einen Eintrag unter *Einstellungen → Apps* an. Auf Wunsch meldet er mdVü für `.md`-Dateien an („Öffnen mit“ und Kontextmenü im Explorer). Wenn Sie es nicht abwählen, installiert er außerdem diese Dokumentation und die Beispieldateien in den Unterordner `Documentation` — der Startmenü-Eintrag *mdVü Dokumentation* öffnet sie in mdVü, so gibt es gleich etwas zum Ausprobieren. Ein neueres Setup installiert einfach über die vorhandene Version.
- **`mdvu.exe`** — das Programm allein, ohne Installation. Dorthin legen, wo es passt — Programmordner, synchronisierter Ordner — und starten.
- **`mdvu-<version>-portable.zip`** — für USB-Stick oder einen Werkzeugordner, der mitreist, siehe [Portabel nutzen](#portabel-nutzen).

Beim allerersten Start wird die Lizenz angezeigt und ist einmalig zu bestätigen. Ohne Installer sorgt *Datei → Als Standard für Markdown registrieren* dafür, dass `.md`-Dateien per Doppelklick in mdVü aufgehen; Windows lässt die Wahl unter Umständen einmal über „Öffnen mit“ bestätigen.

Es sind keine Admin-Rechte nötig, und es werden weder Dienste noch geplante Aufgaben angelegt. Außer in seinen Programmordner schreibt mdVü an genau zwei Stellen — siehe [Deinstallieren](#deinstallieren). Wer gar keine möchte, nimmt den [portablen Modus](#portabel-nutzen).

**Falls SmartScreen warnt:** veröffentlichte Builds sind code-signiert und zeitgestempelt, aber Windows bewertet zusätzlich die *Reputation*, die ein neuer Build erst noch sammeln muss. „Weitere Informationen → Trotzdem ausführen“ startet das Programm; die Signatur lässt sich vorher über *Eigenschaften → Digitale Signaturen* prüfen.

## Portabel nutzen

mdVü läuft auch, ohne Spuren im Benutzerprofil oder in der Registry zu hinterlassen — vom USB-Stick, aus einem synchronisierten Ordner oder aus einem Werkzeugordner, den man von Rechner zu Rechner mitnimmt. Der portable Download (`mdvu-<version>-portable.zip`) enthält `mdvu.exe` und eine leere `settings.yaml`; beide in denselben Ordner entpacken.

**So funktioniert es:** liegt neben `mdvu.exe` eine Datei `settings.yaml`, läuft mdVü im portablen Modus und hält alles in diesem Ordner — `settings.yaml` (Einstellungen), `state.yaml` (zuletzt benutzte Dateien, Fenstergröße, Lizenz-Bestätigung), `user.css`, `favorites.yaml`, `tags.yaml` und den Ordner `notes`. Jede vorhandene EXE wird auf dieselbe Weise portabel: einfach eine leere `settings.yaml` danebenlegen. Wird die Datei gelöscht (oder die EXE woandershin verschoben), nimmt mdVü wieder den normalen Einstellungsordner; beide vermischen sich nie. Einstellungen wandern nicht zwischen den Modi — `user.css`, `favorites.yaml`, `tags.yaml` und den Ordner `notes` bei Bedarf von Hand kopieren.

**Der Ordner muss beschreibbar sein.** Ist er es nicht (etwa unter *Programme* oder auf einem schreibgeschützten Stick), meldet mdVü das beim Start und läuft trotzdem, kann aber nichts speichern — auch nicht die Lizenz-Bestätigung, sodass sie bei jedem Start erneut abgefragt wird.

**Lizenz-Bestätigung:** im portablen Modus steht sie in der `state.yaml`, gebunden an Rechner und Windows-Benutzer. Auf einem Rechner oder Benutzerkonto, auf dem sie noch nicht bestätigt wurde, erscheint die Lizenz einmal — eine von jemand anderem kopierte `state.yaml` zählt nicht. Jeder benutzte Rechner bekommt seinen eigenen Eintrag.

**Was nicht geht:** *Datei → Als Standard für Markdown registrieren* — die Verknüpfung zeigte auf einen Ordner, der wandern oder beim nächsten Mal einen anderen Laufwerksbuchstaben haben kann. *Datei → Markdown-Registrierung entfernen* funktioniert weiterhin, zum Aufräumen nach einer früher installierten Kopie.

*Hilfe → Diagnose* zeigt den Einstellungsordner als *Einstellungen (portabel)*.

## Das Fenster im Überblick

![mdVü-Hauptfenster | 620](img/mdvu-screenshot-main-de.png)

Das Fenster hat keine klassische Menüleiste — das **Hauptmenü sitzt in der Titelleiste** (*Datei*, *Ansicht*, *Werkzeuge*, *Hilfe*), neben den Symbolen der Werkzeugleiste. Menüpunkte nennt dieses Handbuch so, wie sie in der deutschen Oberfläche heißen.

Darunter ist das Fenster geteilt:

- **links oben:** die **Ordneransicht** — der aktuelle Ordner als Baum, nur Markdown- und PDF-Dateien
- **links unten:** die **Gliederung** des geöffneten Dokuments — alle Überschriften als Baum
- **rechts oben:** die **Pfadleiste** mit dem Ort der aktuellen Datei
- **rechts in der Mitte:** das **Dokument**
- **ganz rechts:** Ihre [Notizen](#notizen), wenn eingeblendet
- **unten:** die Statuszeile mit Angaben zum Dokument und Hinweisen, dazu, wo die Datei liegt (Obsidian-Vault, Git-Repository)

Im Kopf jedes Bereichs stehen rechts kleine Symbole: die **Lupe** sucht in diesem Bereich, die **Uhr** in der Ordneransicht filtert nach zuletzt geänderten Dateien, das **Fernglas** über dem Dokument öffnet das [Suchen in Dateien](#suchen-in-dateien). Ein Symbol ist farbig, solange sein Streifen offen oder sein Filter gesetzt ist.

`F6` schaltet den Tastaturfokus reihum zwischen den Bereichen weiter.

## Dateien öffnen

Es gibt mehrere Wege, eine Datei zu öffnen:

- **Drag & Drop:** eine `.md`- oder `.pdf`-Datei oder einen ganzen **Ordner** auf das Fenster ziehen. Ein Ordner wird in der Ordneransicht geöffnet und zeigt seine Ordnerseite. Wird mehreres zugleich fallengelassen, hat eine Datei Vorrang vor einem Ordner.
- **Schnell öffnen** mit `Strg+O`: wie bei der Suche erscheint unter der Pfadleiste eine Leiste. Tippen Sie einen Teil eines Dateinamens, eines Alias (`aliases` im Frontmatter, wie in Obsidian) oder eines Ordnernamens — die Treffer erscheinen darunter in einer Liste, die besten zuerst; Ordner tragen ein 📁, rechts steht jeweils der Ordner des Treffers. Wählen Sie einen Ordner, **betreten** Sie ihn direkt in der Liste: eine Kopfzeile zeigt, wo Sie sind, darunter stehen seine Unterordner und Dateien; Tippen sucht jetzt nur in diesem Ordner (auch tiefer), `Backspace` im leeren Feld geht eine Ebene hoch. Mit der Einstellung `open/quickOpenFolder` = `open` öffnet ein Ordner stattdessen als Ordnerseite, gleich bereit für die Tastatur (Pfeiltasten von Link zu Link). Ordner zählen, wenn darin (auch tiefer) Markdown-Dateien liegen. `↓` wechselt in die Liste, `↑`/`↓` wählen, `Enter` öffnet (im Eingabefeld: den ersten Treffer); `Esc` in der Liste springt zurück ins Eingabefeld, ein zweites `Esc` schließt. Mehrere Wörter müssen alle passen, in beliebiger Reihenfolge; passt nichts zum Namen, prüft mdVü auch die Ordnernamen und zuletzt die Buchstaben der Reihe nach (`mdrd` findet `mdvu-readme`). Gesucht wird zuerst im **Ordner des aktuellen Dokuments** samt Unterordnern — oder, solange die Ordneransicht **gefiltert** ist (ihre Suche, die Uhr, `Strg+Q`), nur in dem, was die gefilterte Ordneransicht zeigt. Jedes weitere `Strg+O` (oder der Knopf rechts in der Leiste) erweitert den Bereich Stufe für Stufe: Ordner des Dokuments, sein ganzer **Vault** bzw. sein **Repository** (sonst der Ordner der Ordneransicht), **alle Favoriten** — und von der letzten Stufe wieder zur ersten. Die Bereiche sind dieselben wie bei der [Suche in Dateien](#suchen-in-dateien). Bei leerem Feld zeigt die Liste die zuletzt geöffneten Dateien.
- **Öffnen-Dialog** mit `Strg+Umschalt+O`.
- **Startseite** (*Datei → Startseite*): die zuletzt geöffneten Dateien und Ihre Favoriten, je einen Klick entfernt. Sobald Sie einmal eine Datei geöffnet haben, startet mdVü mit dieser Seite; die Willkommensseite des Erststarts steht im Menü *Hilfe*.
- **Ordneransicht:** Ein Klick auf eine Datei im Ordnerbaum links oder das Durchblättern mit den Pfeiltasten zeigt sie sofort an — aber nur zum **Hineinschauen** (Peek): Sie landet weder im Verlauf (*Zurück*) noch in den zuletzt benutzten Dateien, und die Pfadleiste zeigt ihren Namen *kursiv*. `Enter` oder ein Doppelklick öffnet die Datei richtig und setzt den Fokus ins Dokument; ein Klick ins Dokument oder `F6` macht dasselbe mit einer angesehenen Datei. `Strg+Umschalt+E` führt zurück in die Ordneransicht. Ein **Ordner** erscheint als eigene Seite: seine Unterordner und Markdown-Dateien mit Größe, Datum und den ersten Zeilen jeder Datei. `Enter` (oder ein Klick in die Seite) wechselt hinein, bereit für die Tastatur — die Pfeiltasten gehen von Link zu Link, `Enter` öffnet eine Datei oder einen Unterordner. Öffnen Sie eine Datei oder einen Ordner, die zu einem Obsidian-Vault oder Git-Repository gehören — per Kommandozeile, Dateidialog, Drag & Drop, Link, Pfadleiste oder aus den zuletzt benutzten Dateien —, zeigt die Ordneransicht den **ganzen Vault bzw. das ganze Repository** und markiert darin die Datei oder den Ordner; bei Verschachtelung den inneren Vault bzw. das innere Repository. Solange Sie sich darin bewegen, bleibt die Ordneransicht stehen. Dateien und Ordner, deren Name mit einem Punkt beginnt (`.git`, `.obsidian` …), werden nicht angezeigt (Einstellung `folderTree/hideDot`), ebenso der Windows-Ordner und versteckte Systemordner wie `$Recycle.Bin` (`folderTree/hideSystem`).
- **Zuletzt verwendet:** Das *Datei*-Menü führt die zuletzt geöffneten Dateien und Ordner. Auch die **Startseite** (*Datei → Startseite*) zeigt die letzten fünf Dateien.
- **Doppelklick im Explorer:** Über *Datei → Als Standard für Markdown registrieren* verknüpft sich mdVü mit `.md`-Dateien (pro Benutzer, keine Admin-Rechte nötig). Windows fragt ggf. einmalig per „Öffnen mit“ nach — siehe [Fehlersuche](#fehlersuche).
- **Kontextmenü im Explorer:** Dieselbe Registrierung ergänzt bei jeder `.md`-Datei — auch wenn ein anderes Programm Standard ist — *Open with mdVü*, *Print with mdVü* (öffnet die Druckvorschau) und *Export as PDF with mdVü*, bei Ordnern *Open in mdVü*. Unter Windows 11 stehen sie unter *Weitere Optionen anzeigen* (`Umschalt+F10`). Wer mit einer früheren Version registriert hat, registriert einmal neu, um sie zu bekommen.
- **Kommandozeile:** `mdvu.exe "C:\Notizen\Liesmich.md"` — siehe [Kommandozeile](#kommandozeile).
- **Mehrere Fenster:** *Datei → Neues Fenster* (`Strg+N`) öffnet das aktuelle Dokument in einem zweiten Fenster; *In neuem Fenster öffnen* im Menü einer Datei oder eines Ordners (Rechtsklick in der Ordneransicht oder auf den Pfad in der Statuszeile) tut dasselbe für diese Datei bzw. diesen Ordner, ebenso `Strg`+Klick auf einen Link oder die mittlere Maustaste auf einen Link oder in der Ordneransicht. Jedes Fenster hat seine eigene Ordneransicht, seinen Verlauf und seine Suche; zuletzt geöffnete Dateien und Favoriten teilen sie sich. Das Programm endet mit dem letzten Fenster.
- **mdVü läuft schon:** eine aus dem Explorer oder per Kommandozeile geöffnete Datei bleibt im laufenden Programm. Liegt sie in einem Vault oder Repository, das in einem der Fenster offen ist, oder im Ordner einer Ordneransicht, öffnet sie dort, und das Fenster kommt nach vorn. Eine Datei außerhalb jedes Vaults oder Repositorys landet in dem Fenster, das schon eine solche Datei zeigt — lose Dateien türmen also keine Fenster auf. Alles andere öffnet ein neues Fenster. *Print with* und *Export as PDF with* laufen immer für sich. Ist in mdVü ein Dialog offen, öffnet die Datei stattdessen in einem eigenen mdVü.

Wird die angezeigte Datei von einem anderen Programm geändert, lädt mdVü sie automatisch neu und zeigt, was sich geändert hat — siehe [Sehen, was sich geändert hat](#sehen-was-sich-geändert-hat); die Scrollposition bleibt erhalten. `F5` lädt von Hand neu und zeigt das Dokument ohne Änderungen. Dateien, die im aktuellen Ordner hinzukommen oder verschwinden, erscheinen im Baum ohne manuelles Auffrischen; das gilt rekursiv, also auch für Unterordner.

Sehr große Dateien werden bis zu einer Grenze von **50 MB** geladen — ein Banner am Dokumentanfang weist darauf hin, dass nur der Anfang angezeigt wird. Siehe [Grenzen](#grenzen).

## PDF-Dateien

mdVü zeigt PDF-Dateien in einer eigenen Ansicht direkt im Fenster — ohne Wechsel in ein anderes Programm. Ein PDF öffnet wie jede andere Datei: aus der Ordneransicht, mit Schnell öffnen (`Strg+O`), dem Öffnen-Dialog, per Drag & Drop, über die Kommandozeile oder einen Link im Dokument, im Vault auch als Wikilink wie `[[bericht.pdf]]`. Ein Link kann eine Seite nennen: `[Handbuch](handbuch.pdf#page=12)`. Ein PDF aus einem Dokument heraus öffnet ohne Rückfrage, weil dabei kein anderes Programm startet.

- **Lesen:** Die Seiten stehen untereinander. Geblättert wird mit dem Mausrad, den Pfeiltasten, `Bild↑`/`Bild↓`, `Leertaste`/`Umschalt+Leertaste`, `Pos1` und `Ende`. Die Statuszeile zeigt die aktuelle Seite als `3 / 40`.
- **Zoom:** `Strg+Plus`/`Strg+Minus`/`Strg+0` oder `Strg`+Mausrad; der Zoom-Chip in der Statuszeile bietet außerdem *Seitenbreite* und *Ganze Seite*.
- **Zurück und Vor** führen wie bei Dokumenten auf die Seite und an die Stelle, die Sie verlassen haben.
- **Verschlüsselte PDFs** fragen nach dem Passwort. Es bleibt nur im Speicher, solange die Datei offen ist, und wird nie gespeichert.
- **Drucken:** `Strg+P` gibt das PDF zum Drucken an seine Standardanwendung. *Als PDF exportieren* steht nicht zur Verfügung, solange ein PDF angezeigt wird.
- **Änderungen auf der Platte:** Ändert ein anderes Programm das PDF, lädt mdVü es neu und bleibt auf derselben Seite.
- **Ordneransicht:** PDF-Dateien stehen neben den Markdown-Dateien; die Einstellung `folderTree/showPdf` (*Einstellungen → Ordnerbaum → PDF-Dateien anzeigen*) blendet sie aus.
- **Suchen:** `Strg+F` durchsucht den Text des PDFs, `F3` springt zum nächsten Treffer. Bedingungen aus der Suchsyntax gehen auch hier, z.B. `rechnung pages:1-3`.
- **Bilder:** Auch Schwarz-Weiß-Scans im Format JBIG2 werden angezeigt. Enthält eine Seite ein Bild, das mdVü nicht vollständig zeigen kann, sagt das ein gelber Streifen oben.
- **Markieren und kopieren:** Text mit der Maus markieren und mit `Strg+C` kopieren, wie in anderen PDF-Programmen.
- **Suchen in Dateien** durchsucht auch den Text von PDFs, siehe *Suchen in Dateien*.

## Sehen, was sich geändert hat

Ändert ein anderes Programm die offene Datei, zeigt mdVü nicht einfach die neue Fassung, sondern **was sich geändert hat** — direkt im Dokument:

- **neue Blöcke** (Absätze, Listenpunkte, Tabellenzeilen …) grün hinterlegt,
- **entfernte Blöcke** rot an der Stelle, an der sie standen — so gebaut, wie sie vorher aussahen: ein entfernter Listenpunkt behält seine Nummer, eine entfernte Tabellenzeile ihre Spalten,
- **entfernte Wörter** innerhalb eines Blocks rot durchgestrichen, direkt vor dem, was sie ersetzt,
- **geänderte Wörter** innerhalb eines Blocks grün markiert — auch Wörter mit geänderter Formatierung (`Wort` → `**Wort**`) und Linktexte, deren Ziel sich geändert hat,
- ein Bild mit neuer Quelle als Ganzes gelb,
- das Frontmatter zeilenweise; eingeklappt wird seine Zeile gelb und nennt, wie viele Zeilen sich geändert haben: `--- frontmatter (5 lines, 2 changed) ---`.

Nach dem automatischen Neuladen verschwinden die roten Teile — entfernte Blöcke und Wörter — nach **5 Sekunden**, nur das Neue bleibt grün; die Einstellung `document/showRemoved` lässt sie stehen (`show`) oder zeigt sie nie (`hide`). Nach einem Vergleich, den Sie selbst angestoßen haben, bleiben sie stehen. Weitere Änderungen summieren sich: Sie sehen immer alles, was sich seit dem ersten Neuladen geändert hat, bis Sie die Anzeige beenden. Die Statuszeile zeigt einen Chip wie `+2 −1 ~3` (eingefügte, entfernte, geänderte Blöcke); ein **Klick auf den Chip** blendet die Änderungen aus, ebenso **`F5`**, das das Dokument ohne sie neu lädt. `Esc` lässt sie bewusst stehen. Auch ein anderes Dokument beendet die Anzeige. Wer das gar nicht möchte, schaltet es mit der Einstellung `document/showChanges` ab; mdVü lädt dann einfach neu.

**Durch die Änderungen gehen:** `C` im Dokument wählt die Einheit *Änderungen* (`CHANGE 2/5` in der Statuszeile): `←`/`→` (und `↑`/`↓`) gehen in Lesereihenfolge von Änderung zu Änderung, entfernte Blöcke eingeschlossen; der Strich am linken Rand markiert die aktuelle. Siehe [Lesen mit der Tastatur](#lesen-mit-der-tastatur).

**Gezielt vergleichen:** Das offene Dokument gilt immer als die neuere Fassung — mdVü zeigt, was der anderen fehlt oder dort anders ist:

- *Werkzeuge → Mit Datei vergleichen...* wählt die ältere Fassung in einem Dateidialog; *Mit aktuellem Dokument vergleichen* im Menü einer Datei (Rechtsklick in der Ordneransicht) tut dasselbe für diese Datei.
- *Werkzeuge → Als Vergleichsreferenz setzen* merkt sich den Text des offenen Dokuments, **wie er gerade ist**. Später — nach einer Änderung in einem anderen Programm oder mit einem anderen offenen Dokument — zeigt *Werkzeuge → Mit Referenz vergleichen*, was sich seitdem geändert hat. Die Referenz gilt, bis mdVü geschlossen wird, und in jedem Fenster. Beide Befehle stehen auch im Menü des Dateinamens in der Statuszeile.
- *Werkzeuge → Mit Fenster vergleichen: …* vergleicht mit dem Dokument, das ein anderes mdVü-Fenster zeigt (mit nur einem Fenster ist der Eintrag ausgegraut).

Nach so einem Vergleich wechselt mdVü in die Einheit *Änderungen* und wählt die erste Änderung. Ein bloßes Neuladen lässt dagegen die Leseposition stehen.

**Nebeneinander:** *Ansicht → Vergleich nebeneinander* (solange Änderungen angezeigt werden) stellt links die frühere Fassung dar — entfernte Blöcke rot, geänderte Wörter rot markiert — und rechts das Dokument nur mit dem Neuen und Geänderten. Beide Seiten scrollen gemeinsam (*Ansicht → Dokument und Quelltext koppeln*). Die Einheit *Änderungen* (`C`) gibt es auf beiden Seiten: rechts ist ein entfernter Block ein Haltepunkt an der Stelle, an der er stand, und die linke Seite markiert ihn; links ist ein hinzugefügter Block ein Haltepunkt an der Stelle, an der er stünde, und die rechte Seite markiert ihn. Auch `F6` erreicht die linke Seite. Jede Seite hat ihre eigene Suche (`Strg+F` dort, wo der Fokus steht) und ein Kontextmenü zum Kopieren. Derselbe Befehl, `Strg+1` oder der Änderungs-Chip führen zur normalen Ansicht zurück. Mit der Einstellung `document/compareView` = `split` öffnen selbst gestartete Vergleiche gleich nebeneinander; das Neuladen nach einer Änderung durch ein anderes Programm bleibt immer in einer Ansicht.

Der Vergleich braucht das ganze Dokument: sehr große Dateien (über 2 MB Text) erscheinen ohne die Änderungen. In Codeblöcken und im Frontmatter sind nur die neuen Zeilen markiert; entfernte Zeilen erscheinen dort nicht. Frontmatter-Schlüssel, die nur umgestellt wurden, erscheinen als entfernte und eingefügte Zeilen.

## Ordneransicht und Suche

Die Ordneransicht zeigt den Ordner des aktuellen Dokuments, gefiltert auf Markdown-Dateien (`*.md`) und PDF-Dateien. Sie ist kein Vault und kein Workspace: es ist schlicht der Ordner, in dem man gerade ist, und sie folgt der Navigation. Der Baum lässt sich beliebig tief aufklappen. In einem Obsidian-Vault oder Git-Repository prüft mdVü jeden Ordner vorab auf Markdown-Dateien und blendet leere aus. Sonst schaut es nur zwei Ebenen voraus — damit etwa `C:\` nicht das ganze Laufwerk durchsucht. Ein Ordner ohne Markdown-Dateien in diesen zwei Ebenen bleibt deshalb stehen und sieht aus wie jeder andere; erst beim Aufklappen prüft mdVü ihn genauer. Findet sich nichts, erscheint er blass und ohne Aufklapppfeil. Auch die Baumsuche und der Filter *zuletzt geändert* gehen dort nur zwei Ebenen unter den geöffneten Ordner — außer zu Dateien, deren Änderung mdVü gerade beobachtet hat. Solange gesucht oder gefiltert wird, sagt das ein Hinweis unter dem Kopf der Ordneransicht; *Alle Ebenen durchsuchen* hebt die Grenze bis zum nächsten Ordnerwechsel auf. Dauerhaft geht das über *Immer alle Ebenen prüfen* im Kontextmenü eines Ordners oder über die Einstellung `folderTree/fullDepth` (Pfade, durch Semikolon getrennt): Zeigt die Ordneransicht einen solchen Ordner oder einen darin, prüft, durchsucht und beobachtet mdVü ihn auf allen Ebenen wie einen Vault. Ein zweiter Klick auf den Eintrag trägt den Ordner wieder aus; an einem Unterordner eines eingetragenen Ordners erscheint er abgehakt und grau. Änderungen auf der Platte beobachtet mdVü in einem Vault, Repository oder Favoriten-Ordner im ganzen Baum, sonst nur in den aufgeklappten Ordnern und im Ordner der offenen Datei.

**Zuletzt geändert.** Ein farbiger Punkt hinter einer Datei zeigt, wie lange die letzte Änderung her ist — rot bis 10 Minuten, orange bis eine Stunde, gelb bis ein Tag, grau bis eine Woche. Ein Ordner zeigt den Punkt der zuletzt geänderten Datei darin, auch wenn er zugeklappt ist. Die Punkte gehen mit, solange mdVü offen ist, auch bei Änderungen durch andere Programme, und eine eben geänderte oder neue Datei leuchtet kurz auf. Die Uhr ⏱ im Kopf der Ordneransicht filtert den Baum: nur Dateien zeigen, die in den letzten 10 oder 30 Minuten, der letzten Stunde, den letzten 24 Stunden, 3 Tagen, der letzten Woche, im letzten Monat, in den letzten 3 Monaten oder im letzten Jahr geändert wurden. Der Filter bleibt beim Suchen in der Ordneransicht und beim Wechsel in einen anderen Ordner eingeschaltet; beim nächsten Start ist er wieder aus.

`Strg+F` öffnet den Suchstreifen für das Haupt-Pane — also für die gerade sichtbare Ansicht: Dokument, Quelltext, CSS oder Druckvorschau. `F3` und `Umschalt+F3` springen zum nächsten bzw. vorherigen Treffer im Haupt-Pane, egal wo der Fokus gerade steht: im Suchfeld, im Dokument, auch in Ordneransicht oder Gliederung. Man kann also weiterlesen und mit `F3` weiterspringen.

`Strg+F3` sucht dort, wo Sie gerade sind — der Bereich mit dem Tastaturfokus bekommt den Streifen. So erreicht man mit der Tastatur Ordneransicht und Gliederung, und anders als `Strg+F` schaltet diese Taste den Streifen auch wieder aus. Mit der Maus tut die **Lupe im Kopf** eines Bereichs dasselbe für diesen Bereich.

In der **Ordneransicht** und in der **Gliederung** erscheint der Streifen über dem Baum. Während der Eingabe wird der Baum gefiltert — auf passende Dateien bzw. Überschriften —, Treffer werden hervorgehoben. Die Pfeil-runter-Taste setzt den Fokus vom Suchfeld in den Baum — tippen, dann blättern, ganz ohne Maus. Nach dem Schließen ist der Baum wieder so aufgeklappt wie vor der Suche.

**Einfach lostippen** in der Ordneransicht oder der Gliederung: Die Markierung springt zum nächsten sichtbaren Eintrag, dessen Name passt (gleiche Regeln wie bei `Strg+Q`: der Name beginnt mit dem Getippten, ein Leerzeichen steht für „beliebig viel dazwischen“), alle Treffer werden hervorgehoben — gefiltert wird nichts, zugeklappte Ordner bleiben zu. Der Streifen über dem Baum zeigt den Text und *Treffer / gesamt*, der Fokus bleibt im Baum; `F3` und `Umsch+F3` springen zum nächsten bzw. vorigen Treffer, die `Rücktaste` korrigiert, `Esc` oder ein Klick in den Baum beendet. `Strg+F3` erweitert den Text auf den ganzen Baum.

**Diesen Ordner filtern** — `Strg+Q` (oder `Strg+Umsch+F3`) ist der schnelle Weg: Der Streifen öffnet sich für den Ordner, in dem Sie gerade stehen. Was Sie tippen, filtert nur diesen Ordner — die markierte Datei und ihre Nachbarn, keine Unterordner; der Rest des Baums bleibt, wie er ist. Sonderzeichen zählen nicht, und der Name muss mit dem Getippten **beginnen**: `dboadre` findet `[dbo].[Adresse]`, `adr` findet `Adresse.md`, aber nicht `Postadresse.md`. Ein **Leerzeichen** steht für „beliebig viel dazwischen“: `dbo copy` findet `dbo.cn_AdCopy`. Ein Leerzeichen ganz vorn lässt auch den ersten Teil irgendwo stehen: ` adr` findet auch `Postadresse.md`. Der Knopf `~` — oder nochmal `Strg+Q` im Feld — schaltet auf die Obsidian-Art um: alle Zeichen in dieser Reihenfolge, egal was dazwischen steht (`dcac` findet `dbo.cn_AdCopy`). In Anführungszeichen wird genau so gesucht, wie getippt. Pfeil runter springt zum ersten Treffer; `Strg+F3` erweitert denselben Text auf den ganzen Baum, dort gelten dieselben Regeln. In der Gliederung filtert `Strg+Q` die Überschriften einer Ebene.

Im **Dokument, im Quelltext, im CSS-Editor und in der Druckvorschau** erscheint der Streifen unter der Pfadleiste und arbeitet wie die Suchleiste eines Browsers: `Eingabe` und `Umschalt+Eingabe` gehen durch die Treffer (im Dokument und in der Druckvorschau führt ein weiteres `Eingabe` stattdessen in den Text — s. *Lesen mit der Tastatur*), ein Zähler zeigt *Treffer / gesamt*, und alle Treffer sind gleichzeitig hervorgehoben. Drei Umschalter verfeinern die Suche:

| Umschalter | Bedeutung |
|---|---|
| `Aa` | Groß-/Kleinschreibung beachten (standardmäßig aus) |
| `.*` | Suchtext als regulären Ausdruck lesen |
| `Sel` | Suche auf die aktuelle Auswahl beschränken (nur im Dokument; braucht eine nicht-leere Auswahl) |

Im **Dokument** durchsucht mdVü immer den ganzen Text — auch Teile sehr großer Dateien, die noch gar nicht angezeigt wurden; gefunden wird, was man sieht (`foo` trifft auch `**fo**o`, aber nicht eine Link-Adresse). Beim Tippen sucht mdVü erst, wenn Sie kurz innehalten (0,3 Sekunden), und erst ab **3 Zeichen** — so bleibt die Eingabe auch in großen Dokumenten flüssig. `Eingabe` und `F3` suchen sofort, auch kürzere Begriffe. Steht der Begriff in Anführungszeichen (`"ab"`), wird genau dieser Text gesucht, auch wenn er kurz ist oder am Rand Leerzeichen hat. Bei sehr vielen Treffern werden die ersten 10 000 markiert; die Statuszeile sagt Bescheid.

Nochmal `Strg+F3` oder der `X`-Knopf schließt den Streifen — Hervorhebungen verschwinden, der Ordnerfilter wird aufgehoben. Die Suche ist ein Modus: `Esc` im Dokument, in der Ordneransicht oder auf einem Knopf des Streifens führt zuerst zurück ins Suchfeld; `Esc` im Feld schließt den Streifen. Der Suchbegriff selbst bleibt erhalten: `Strg+F` holt ihn wieder ins Feld, `F3` nimmt die Suche beim ersten Treffer wieder auf. Damit kann `F3` auch ohne sichtbaren Streifen Hervorhebungen im Dokument stehen lassen; `Esc` im Dokument räumt sie weg.

Solange eine Dokumentsuche läuft — der Streifen ist offen, oder `F3` hat Hervorhebungen stehen lassen —, **wandert sie beim Öffnen eines anderen Dokuments mit**: Der Begriff wird dort sofort gesucht, die Treffer werden hervorgehoben. Die Ansicht springt dabei nicht zum ersten Treffer; `Eingabe` oder `F3` führt dorthin. Eine geschlossene Suche bleibt geschlossen.

Es ist immer höchstens ein Streifen offen; ein Ansichtswechsel schließt den Streifen des Haupt-Panes (die Streifen über den Bäumen bleiben).

In der Druckvorschau setzt `↓` oder ein weiteres `Eingabe` den Fokus auf die Seiten: Die Pfeiltasten gehen dann durch die Treffer, die Statuszeile zeigt `HIT 2/7`, `Bild↑`/`Bild↓` und das Mausrad blättern weiter. `Esc` führt zurück ins Suchfeld.

Hinweis zur Druckvorschau: Sie durchsucht, was tatsächlich paginiert wurde. Dokumente, die an der 200-Seiten-Grenze abgeschnitten sind, enden auch für die Suche dort.

## Suchen in Dateien

`Strg+Umschalt+F` öffnet einen Streifen, der **alle Markdown- und PDF-Dateien** eines Bereichs auf einmal durchsucht. Es gibt bis zu vier Bereiche; der Knopf neben dem Suchfeld zeigt den aktuellen:

| Bereich | Was er umfasst |
|---|---|
| Gefiltert im Ordnerbaum | nur solange die Ordneransicht gefiltert ist (ihre Suche, die Uhr, `Strg+Q`): genau die Dateien, die die gefilterte Ordneransicht zeigt; ein Ordner, der nur mit seinem Namen trifft, zählt mit seinem ganzen Inhalt |
| Ordner des Dokuments | der Ordner des aktuellen Dokuments samt Unterordnern (auf einer Ordnerseite: dieser Ordner); entfällt, wenn er selbst der Vault bzw. das Repository ist |
| Ort des Dokuments | den Obsidian-Vault des aktuellen Dokuments, sonst sein Git-Repository, sonst den Ordner der Ordneransicht (samt Unterordnern) |
| Alle Favoriten | alle Ordner unter Ihren Favoriten auf einmal; die Treffer nach Favorit gruppiert |

Die Bereiche gehen von eng nach weit, der Streifen beginnt immer beim ersten: bei der gefilterten Ordneransicht, wenn ein Filter aktiv ist, sonst beim Ordner des Dokuments. Ein weiteres `Strg+Umschalt+F` bei Cursor im Suchfeld (oder ein Klick auf den Bereichs-Knopf) wechselt zum nächsten, weiteren Bereich — nach dem letzten geht es wieder beim ersten los. Eine Suche in der Ordneransicht bleibt dabei offen, ihr Filter gilt also weiter. Der gefilterte Bereich wird beim Start der Suche festgestellt: `F5` auf der Trefferliste nimmt den Filter, der dann gerade aktiv ist. Andere Orte, etwa alle Orte mit einem Ihrer eigenen [Tags](#tags), kommen mit `scope:` in den Suchtext (s. Suchsyntax). Markierter Text oder der Begriff einer laufenden Dokumentsuche wird übernommen. `Enter` startet die Suche; zeigt das Dokument schon die Trefferliste genau dieser Suche, setzt `Enter` stattdessen den Fokus in die Liste (`F5` sucht neu). `↓` landet immer in der Liste — sind Begriff oder Schalter seither geändert, wird vorher gesucht, man landet also nie in alten Ergebnissen. `Aa` beachtet Groß-/Kleinschreibung; ein Begriff in Anführungszeichen (`"ab"`) sucht genau diesen Text. Zwei weitere Umschalter legen Wortgrenzen fest — es ist immer höchstens einer an:

| Umschalter | Bedeutung |
|---|---|
| `ab…` | Wortanfang, auch nach Bindestrich oder Satzzeichen: `der` findet *derzeit* und *Nord-der*, aber nicht *oder* |
| `\|ab\|` | nur ganze Wörter |
| `.*` | Begriff als regulären Ausdruck lesen; die Wortgrenzen-Umschalter gelten dann nicht (im Muster `\b` verwenden). Die Links der Trefferliste nehmen das mit |

Suchen beim Tippen gibt es hier nicht: eine Suche über Tausende Dateien beginnt erst, wenn Sie sie anstoßen.

Das Ergebnis ist ein **eigenes Dokument** mit eigenem Platz im Verlauf:

- zuerst die Dateien, deren **Name** passt, auch ohne Treffer im Text;
- dann die Treffer nach Ordnern gruppiert — jede Datei mit der Zahl ihrer Treffer und bis zu drei Zeilen Kontext, der Treffer hervorgehoben;
- ein Klick auf den Dateinamen öffnet die Datei am ersten Treffer, ein Klick auf eine Zeilennummer genau an diesem Treffer. Die Dokumentsuche ist dort schon belegt, `F3` geht also in der Datei weiter. Die Liste öffnet bereit für die Tastatur: Pfeiltasten oder `Tab` gehen von Treffer-Link zu Treffer-Link, `Eingabe` öffnet ihn (s. *Lesen mit der Tastatur*).

**Zurück** (`Alt+←`) führt zur Trefferliste an die Stelle, von der Sie kamen. Die Liste wird aufbewahrt — die letzten fünf Trefferlisten hält mdVü im Speicher —, sie sieht also genauso aus wie vorher, auch wenn sich Dateien inzwischen geändert haben. `F5` auf der Trefferliste sucht neu. Weil die Liste ein Dokument ist, können Sie darin suchen (`Strg+F`), sie drucken oder als PDF speichern, und ihre Gliederung zeigt die Ordner und Dateien.

Große Ordner werden im Hintergrund durchsucht: die Liste wächst, während Sie lesen, die Fußzeile zeigt den Fortschritt. Wer ein anderes Dokument öffnet, bricht eine laufende Suche ab; zurück auf der Liste wird dann neu gesucht. Dateien über der Ladegrenze (50 MB) werden wie in der Anzeige bis zu dieser Grenze durchsucht; die Liste kennzeichnet sie.

mdVü durchsucht **den Text, den Sie sehen** — in Dateien genau wie im Dokument, beide zählen also dieselben Treffer: Frontmatter (Eigenschaften) gehört dazu und ist in der Liste gekennzeichnet, `%%Kommentare%%`, Linkziele und Markdown-Auszeichnung dagegen nicht. Die Suche in Obsidian findet Kommentare. Versteckte Ordner (mit Punkt am Anfang, etwa `.obsidian` oder `.git`) werden übersprungen, durchsucht werden nur `*.md`-Dateien.

**PDF-Dateien** werden ebenfalls nach ihrem Text durchsucht. Ein Treffer zeigt seine Seite (`S. 12`) statt einer Zeilennummer, der Link öffnet das PDF genau an diesem Treffer. PDFs ohne lesbaren Text (gescannte Seiten ohne Textebene) und solche mit Passwort stehen unter *Nicht durchsucht*, mit dem Grund. Das Lesen von PDFs dauert viel länger als bei Markdown-Dateien: Wer dieselben PDFs öfter durchsucht, schaltet *Einstellungen → Suchen in Dateien → Text von PDFs merken* ein (`search/pdfTextCache`, Vorgabe aus). mdVü legt den gelesenen Text dann in einem Cache auf diesem Rechner ab — unverschlüsselt im Benutzerprofil, höchstens 200 MB, nie für PDFs mit Passwort —, und spätere Suchen sind schnell. Dauert das Lesen der PDFs einige Sekunden und ist die Einstellung aus, weisen Trefferliste und Streifen darauf hin.

Bedingungen wie `pages:`, `role:` oder `fontsize:` gelten für die Treffer der Suchbegriffe daneben, nicht für die Datei. Markdown-Dateien haben keine Seiten; dort finden diese Bedingungen nichts. In PDFs heißt `line:( … )` derselbe Absatz; `section:( … )` findet in PDFs noch nichts.

### Suchsyntax

Mehrere Wörter finden Dateien, die **alle** enthalten, in beliebiger Reihenfolge. Die Schreibweise folgt Obsidian und GitHub:

| Eingabe | Findet |
|---|---|
| `rechnung mahnung` | Dateien mit beiden Wörtern (im Dateinamen oder im Text) |
| `rechnung OR mahnung` | Dateien mit einem davon (`OR` großgeschrieben) |
| `rechnung -entwurf` | *rechnung*, aber nicht *entwurf* (auch `NOT entwurf`) |
| `(a OR b) c` | Klammern gruppieren |
| `"offene Posten"` | genau diesen Text |
| `/rech(nung)?/` | einen regulären Ausdruck |
| `#todo` | Dateien mit dem Tag *todo* — eigener oder im Dokument, auch `#todo/untertag` |
| `tag.own:todo` | nur eigene Tags; `tag.fm:` nur das Frontmatter, `tag.-fm:` alles außer dem Frontmatter |
| `tag:todo,idee` | einen der Tags (Komma oder Semikolon = oder); `tag:=todo` ohne Untertags |
| `file:readme`, `path:2026` | Dateiname bzw. Pfad enthält es (`file:=readme.md`: genau) |
| `content:rechnung` | nur im Text, nicht im Dateinamen |
| `line:(rechnung offen)` | beide Wörter in derselben Zeile; `section:( … )` im selben Abschnitt (von einer Überschrift bis zur nächsten) |
| `rechnung pages:1-3` | in PDFs: nur Treffer auf den Seiten 1 bis 3; auch `pages:-5` (bis Seite 5), `pages:9-`, `pages:last2`, `pages:1-3,7` |
| `rechnung role:heading` | in PDFs: Treffer in Überschriften; auch `body` (Fließtext), `footnote`, `header`, `footer` |
| `rechnung fontsize:>=14` | in PDFs: Treffer in Schrift ab 14 pt; `relsize:>=1.2` vergleicht mit dem Fließtext, `style:bold`, `font:helvetica` |
| `page:(rechnung mahnung)` | in PDFs: beide Wörter auf derselben Seite |
| `modified:>=-7d` | in den letzten sieben Tagen geändert; auch `modified:2026-10` (im Oktober), `modified:<2026`, `modified:2026-01..2026-03`, `created:` |
| `size:>1mb` | größer als 1 MB; `size:10kb..1mb` für einen Bereich |
| `[status]` | das Frontmatter hat die Eigenschaft *status* |
| `[status:entwurf,review]` | die Eigenschaft enthält einen der Werte; `[prio>=2]`, `[status!=fertig]` vergleichen |
| `[kunde.name:müller]` | eine verschachtelte Eigenschaft; durch eine Liste heißt es „irgendein Eintrag“, z.B. `[aliases:x]` |
| `scope:favorites` | woanders suchen: `vault`, `repo`, `folder` (zum Bereich, der im Streifen gewählt ist), `favorites`, `#tag`; mit Komma mehrere |

Ohne Suchwort (nur `#todo`, `file:` …) ist das Ergebnis eine einfache Liste der passenden Dateien. Außer Buchstaben, Ziffern und `_` — sowie `-` oder `/` innerhalb eines Worts — sind Zeichen reserviert: einen Begriff wie `C#`, `a&b` oder `datei.md` setzen Sie in Anführungszeichen. Ein Fehler in der Suche erscheint in der Statuszeile.

Datumsangaben schreiben Sie als `2026-10-19`, `2026-10` (ein Monat), `2026-Q4`, `2026-W42` oder relativ zu heute: `today`, `yesterday`, `-7d`, `-2w`, `-3m`, `-1y` (jeweils ein ganzer Tag). Im Vergleich mit einem Zeitraum heißt `=` oder `:` darin, `<` davor und `>` danach. Größen nehmen `b`, `kb`, `mb`, `gb`. In `[ … ]` darf auch gerechnet werden (`[preis * menge > 1000]`); `-` ist dort immer ein Minus, ein Eigenschaftsname mit Bindestrich steht deshalb in Anführungszeichen: `["fällig-am"<today]`. Ein einzelnes Wort rechts ist Text (`[status=entwurf]`); `=` vergleicht genau, `:` ohne Groß-/Kleinschreibung und findet auch Teile.

`created:` ist das Erstelldatum des Dateisystems — Kopieren oder Auschecken setzt es neu; eine Eigenschaft `created` im Frontmatter ist verlässlicher (`[created<2026]`).

## Gliederung

Unterhalb der Ordneransicht zeigt mdVü die **Gliederung** des aktuellen Dokuments — alle Überschriften als Baum, nach Ebenen verschachtelt. Ein Klick springt zur entsprechenden Stelle im Dokument; das Sprungziel leuchtet kurz auf, damit das Auge es sofort findet. Wie in der Ordneransicht schauen Klick und Pfeiltasten nur hinein; erst `Enter` oder ein Doppelklick nimmt den Sprung in den Verlauf auf, *Zurück* führt dann wieder zu diesem Kapitel.

Bei einem langen Dokument ist die Gliederung der schnellste Weg: kein Scrollen, kein Suchen, ein Klick. Bei sehr vielen Überschriften hilft `Strg+F3` mit dem Fokus in der Gliederung: Der Streifen filtert sie auf die Überschriften, die den Suchtext enthalten — samt der übergeordneten, damit man sieht, wo sie stehen.

## Lesen mit der Tastatur

mdVü ist ein Leser, das Dokument braucht also nicht ständig einen Textcursor — die Tasten sind frei, um sich in **Einheiten** durchs Dokument zu bewegen, ähnlich wie man im Browser per Tab durch die Links geht. Der Footer zeigt immer die aktive Einheit:

| Taste | Einheit | Footer | Pfeiltasten |
|---|---|---|---|
| `0` | Scrollen | `SCROLL` | scrollen wie im Browser, ebenso `Bild↑`/`Bild↓` und `Pos1`/`Ende` (Grundeinstellung) |
| `1` | Caret | `CARET` | bewegen einen Textcursor zeichen- und zeilenweise, wie nach einem Klick in den Text |
| `L` | Links | `LINK 3/41` | `←`/`→` voriger/nächster Link in Lesereihenfolge, `↑`/`↓` nächstgelegener Link in der Zeile darüber/darunter |
| `H` | Treffer | `HIT 2/17` | gehen durch die Treffer der Dokumentsuche (`Strg+F`) |
| `C` | Änderungen | `CHANGE 2/5` | gehen durch die Änderungen, nur solange sie angezeigt werden ([Sehen, was sich geändert hat](#sehen-was-sich-geändert-hat)) |

Ein Klick auf die Einheit im Footer öffnet ein Menü mit allen Einheiten.

`F7` schaltet zwischen Scrollen und Caret um (wie *Caret Browsing* im Browser). `Tab` und `Umschalt+Tab` gehen immer zum nächsten/vorigen Link, egal welche Einheit gilt, und `Eingabe` folgt dem aktiven Link — bzw. dem Link am Caret. Der erste Link ist der erste **im Bild**, nicht der erste im Dokument; der aktive Link ist hervorgehoben (CSS: `highlight.nav`). `↑`/`↓` bewegen sich wirklich senkrecht: Sie überspringen die übrigen Links derselben Zeile und gehen zum nächstgelegenen Link in der nächsten Zeile darüber bzw. darunter, die einen hat.

Der Weg aus der Suche: In der Suchleiste des Dokuments sucht das erste `Eingabe`, jedes weitere `Eingabe` — und `↓` jederzeit — setzt den Fokus ins Dokument mit der Einheit *Treffer*, `←`/`→` gehen dann durch die Treffer weiter. Die Trefferliste von *Suchen in Dateien* öffnet mit der Einheit *Links*: sobald Sie hineinwechseln, ist der erste Link im Bild hervorgehoben, `Eingabe` öffnet ihn. Die Markierung bleibt an ihrem Ziel, auch wenn eine große Suche noch Ergebnisse nachliefert.

Ein Klick in den Text schaltet auf den Caret. `Esc` geht den Weg zurück, den Sie gekommen sind: von Links oder Treffern ins Feld des offenen Suchstreifens (Dokumentsuche oder Suchen in Dateien) — ein zweites `Esc` dort schließt ihn und führt zurück ins Dokument beim Scrollen —, ohne Streifen direkt zum Scrollen. Die Einheit gehört zum Ort im Verlauf: **Zurück** bringt sie wieder, samt aktivem Link. Wer in der Einheit *Links* einem Link folgt, bleibt darin — das nächste Dokument beginnt beim ersten Link im Bild. Ein Link, der eine Suche mitbringt (wie die Treffer von *Suchen in Dateien*), öffnet stattdessen mit dieser Suche. Die Tasten `2` bis `5` sind für Wörter, Sätze, Absätze und Überschriften reserviert. Links funktionieren auch in sehr großen Dokumenten, auch in Teilen, die noch nicht angezeigt wurden.

## Favoriten

Ordner, zu denen Sie oft zurückkehren — Ihre Vaults, Ihre Repositories —, lassen sich als **Favoriten** merken. `Strg+D` nimmt den Ordner der Ordneransicht auf oder entfernt ihn wieder; der **Stern** in der Leiste ist gefüllt, wenn der aktuelle Ordner ein Favorit ist. Ein Klick auf den Stern (oder `Strg+Umschalt+D`) öffnet die Liste: Pfeiltasten und `Enter` öffnen einen Favoriten, `Entf` entfernt den markierten. Die Favoriten stehen auch im Menü **Datei**, und das Menü zu einer Datei oder einem Ordner (Rechtsklick in der Ordneransicht) nimmt sie auf oder entfernt sie. Die Suche in Dateien kann **alle Favoriten** auf einmal durchsuchen. mdVü speichert sie in `favorites.yaml` bei den übrigen Einstellungen.

## Tags

Dateien und Ordner lassen sich mit **eigenen Tags** versehen — ohne dass sich eine Datei ändert: mdVü legt sie im Einstellungsordner ab, ein Git-Repository oder ein fremder Vault bleibt also unberührt. Rechtsklick auf eine Datei oder einen Ordner (in der Ordneransicht, auf den Pfad in der Statuszeile oder irgendwo im geöffneten Dokument), dann **Tags…**: die Liste zeigt alle Ihre Tags mit Häkchen; ein Klick setzt oder entfernt einen, und die Liste bleibt offen, sodass sich mehrere setzen lassen. **Neuer Tag…** fragt nach einem Namen — Buchstaben, Ziffern, `_`, `-` und `/`, mindestens ein Zeichen keine Ziffer; `projekt/mdvu` zählt auch als `projekt`. Ein Tag an einem **Ordner** gilt für alles darunter; solche geerbten Tags stehen ausgegraut mit dem Ordner, von dem sie kommen. Die Seite eines Ordners zeigt seine Tags oben.

In der Suche in Dateien durchsucht `scope:#tag` alle Orte mit diesem Tag auf einmal — praktisch für Ordner, die über mehrere Vaults verstreut sind, etwa alle `Protokoll`-Ordner mit `#tagesprotokoll`. *Datei → Tags anzeigen* listet alle Tags mit ihren Orten. Wird ein Ort umbenannt oder verschoben, während mdVü läuft, ziehen seine Tags mit; Orte, die sich nicht mehr finden, stehen dort gesondert — mit Links, um die Tags dem neuen Ort zuzuordnen oder sie zu entfernen.

Tags, die im **Frontmatter** eines Dokuments stehen (`tags:` oder `tag:`, als Liste oder mit Kommas getrennt), zählen ebenso — eigene Tags und Dokument-Tags sind ein gemeinsamer Satz. Oben im Dokument zeigt eine Zeile alle seine Tags: Dokument-Tags gefüllt, eigene nur umrandet; ein Klick listet alle Dateien mit diesem Tag im selben Vault, Repository oder Ordner. Bei vielen Tags zeigt `+n` am Ende den Rest. Die Statuszeile zeigt die Anzahl (`#3`); ein Klick öffnet die Liste samt Herkunft jedes Tags. Im Suchfeld der *Suche in Dateien* listet `#name` alle Dateien mit diesem Tag und beschränkt jede Suche auf sie; `tag.own:name` zählt nur eigene Tags, `tag.fm:name` nur das Frontmatter (siehe [Suchsyntax](#suchsyntax)). Die eigenen Tags speichert mdVü in `tags.yaml` bei den übrigen Einstellungen.

## Notizen

In den **Notizen** sammeln Sie Stellen, zu denen Sie zurückkehren möchten, und schreiben eigenen Text dazu. `Strg+M` nimmt auf, was Sie gerade vor sich haben; die Notizen erscheinen rechts im Fenster. Der Fokus bleibt, wo er ist, Sie können also weiterlesen und weitersammeln. Was aufgenommen wird, hängt davon ab, wo Sie sind:

- **markierter Text** in einem Dokument oder PDF: ein Link auf die Stelle, darunter der Text selbst
- die gewählte **Datei** oder der gewählte **Ordner** in der Ordneransicht bzw. die gewählte **Überschrift** in der Gliederung
- der aktive **Link**, wenn Sie mit der Tastatur durch die Links gehen
- sonst die geöffnete **Datei**, im PDF mit der aktuellen Seite

Dasselbe bieten das Kontextmenü und das Menü *Ansicht* mit *Zu den Notizen hinzufügen*. *In den Notizen kommentieren...* setzt zusätzlich den Cursor unter den neuen Eintrag, bereit für Ihren Kommentar. Dateien, die Sie aus dem Explorer auf die Notizen ziehen, werden zu Links.

`Strg+Umschalt+M` zeigt die Notizen und setzt den Fokus hinein; dort noch einmal gedrückt, blendet es sie aus. Mit der Maus geht das über *Ansicht → Notizen*. Ein Klick auf einen Link öffnet die Stelle, mit der Tastatur geht das über die Pfeiltasten und `Enter`.

**Schreiben:** Doppelklick neben einen Link, `F2` oder ein Klick auf den Stift im Kopf; `Esc` beendet das Bearbeiten. Es gibt fett (`Strg+B`), kursiv (`Strg+I`), Code (zwischen Backticks) und zwei Überschriften-Ebenen (`Alt+1`, `Alt+2`, mit `Alt+0` zurück zu normalem Text). Beim Bearbeiten öffnet `Strg`+Klick einen Link. Gespeichert wird automatisch.

**Gemerkte Textstellen sind hinterlegt,** im Dokument wie im PDF. Steht die Maus darüber, zeigt die Statuszeile die Notiz und Ihren Kommentar; *In Notiz … zeigen* im Kontextmenü führt dorthin. Hat sich der Text seither geändert, bekommt die Stelle eine andere Farbe.

Das Symbol im Kopf verwaltet **mehrere Notizen** (neu, umbenennen, löschen, Ordner öffnen). Sie liegen als Markdown-Dateien im Ordner `notes` bei den übrigen Einstellungen; Ihre Dokumente werden nie geändert. Ändert ein anderes Programm eine Notiz, während Sie sie bearbeiten, fragt mdVü, welche Fassung bleiben soll. Links in Notizen führen nur zu Stellen in mdVü; Web-Adressen bleiben einfacher Text.

## Pfadleiste, vor und zurück

Über dem Dokument zeigt die **Pfadleiste** den Ort der aktuellen Datei. Jedes Segment ist klickbar: Ein Klick auf einen Ordner öffnet ihn in der Ordneransicht und zeigt seine Ordnerseite.

**Das Menü zur Datei.** Ein Klick auf den Dateipfad in der Statuszeile öffnet ein Menü zu dieser Datei: Pfad kopieren, im Explorer zeigen, in Obsidian öffnen (innerhalb eines Vaults) oder mit einem anderen Programm, das für `.md`-Dateien installiert ist. Dasselbe Menü öffnet ein Rechtsklick auf eine Datei oder einen Ordner in der Ordneransicht oder auf die **Obs**/**Git**-Plakette in der Statuszeile — in der Ordneransicht auch per Tastatur mit `Umschalt+F10` oder der Kontextmenü-Taste.

Wie im Browser navigiert mdVü durch die Historie: Pfeil-Symbole in der Leiste oder `Alt+←` / `Alt+→`. Ein **Rechtsklick auf die Pfeile** öffnet die Verlaufsliste — damit lässt sich ein früheres Dokument direkt anspringen, statt sich Schritt für Schritt zurückzuklicken.

**Zurück führt an die Stelle, an der Sie waren** — nicht an den Dokumentanfang. mdVü merkt sich dafür die oberste sichtbare Zeile im Text, nicht eine Pixelposition; das passt auch dann noch, wenn sich Fensterbreite oder Zoom inzwischen geändert haben oder das Dokument erst stückweise nachgeladen wird. Ist die Datei inzwischen kürzer geworden, landet man am Ende. Eine laufende Suche im Dokument kommt mit zurück: Suchbegriff, Optionen, aktiver Treffer und Streifen. Wer die Suche vor dem Weitergehen mit `Esc` geschlossen hat, findet sie beim Zurückblättern auch nicht wieder.

Links innerhalb von Dokumenten funktionieren wie erwartet: ein relativer Link auf eine andere `.md`-Datei öffnet diese Datei, ein Link auf eine Überschrift (`#abschnitt`) springt im Dokument, ein `http(s)`-Link geht nach Rückfrage in den Browser. Links, die ins Leere oder ins Zwielichtige führen, werden abgelehnt statt befolgt. Ein Link der Form `mdvu:open?uri=…&find=…` bzw. `&mark=…` öffnet ein Dokument und markiert dabei Fundstellen oder Zeilen — siehe [Fundstellen verlinken](markdown-support.de.md#fundstellen-verlinken).

**Sprünge innerhalb eines Dokuments gehören zum Verlauf.** Wer einem Link auf eine Überschrift im selben Dokument folgt, bekommt einen Eintrag; *Zurück* führt an die Stelle des Links – und der Link, von dem man kam, ist einen Moment lang markiert, damit das Auge ihn wiederfindet. Dasselbe geschieht bei der Rückkehr aus einem anderen Dokument. Die Verlaufsliste (Rechtsklick auf die Pfeile) zeigt bei einem solchen Eintrag die Überschrift hinter dem Dateinamen.

**Wohin ein Link führt.** Links, die mdVü verlassen – Webadressen und E-Mail-Links –, haben eine eigene Farbe; so erkennt man sie vor dem Klick neben den Links innerhalb der eigenen Dokumente. Die Rückfrage vor dem Öffnen des Browsers bleibt. Solange die Maus auf einem Link steht, zeigt die Statuszeile sein Ziel statt des Dateinamens; in der Link-Einheit (`L`) das Ziel des aktiven Links. Die Farbe lässt sich im eigenen [CSS](css-customizing.de.md) über `a.external` ändern.

## Ansichten und Fenster

Der Dokumentbereich zeigt das Dokument in zwei Ansichten oder beide nebeneinander; Stylesheet, Druckvorschau und Einstellungen öffnen eigene Fenster:

| Ansicht | Kürzel | Wofür |
|---|---|---|
| **Markdown** | `Strg+1` | das gerenderte Dokument — die normale Ansicht |
| **Quelltext** | `Strg+2` | der rohe Markdown-Text, syntaxgefärbt, nur lesend |
| **Dokument und Quelltext** | `Strg+3` | beide nebeneinander, gemeinsam scrollend (*Ansicht → Dokument und Quelltext koppeln*, Einstellung `document/splitSync`); Suche und Zoom gelten dem Bereich mit dem Fokus, `Strg+Umschalt+Leertaste` oder ein Doppelklick auf seinen Kopf maximiert ihn |
| **CSS** | *Ansicht → CSS* | das eigene Stylesheet in einem Editor-Fenster, siehe [Darstellung anpassen](#darstellung-anpassen) |
| **Druckvorschau** | `Strg+F2` | das umbrochene Dokument, so wie es druckt, in einem eigenen Fenster |
| **Einstellungen** | `Strg+,` | ein Fenster für alle Dokumentfenster, siehe [Einstellungen](#einstellungen) |

Änderungen am Stylesheet wirken nach einer kurzen Tipp-Pause im Dokument und in einer offenen Druckvorschau; ändert sich das Dokument, baut sich die Vorschau neu auf.

## Drucken und PDF

mdVü bringt eine eigene Druck- und PDF-Ausgabe mit — kein Umweg über den Browser oder einen PDF-Druckertreiber:

- **Druckvorschau** (`Strg+F2`): auch bei umfangreichen Dokumenten stehen 100 Seiten in wenigen Sekunden bereit.
- **Seiteneinrichtung:** Eine Leiste oben in der Druckvorschau wählt Drucker, Papierformat (A3, A4, A5, A6, Letter, Legal) und Hoch- oder Querformat. Die Vorschau wird sofort neu umbrochen, Druck und PDF verwenden genau dieses Format — was die Vorschau zeigt, kommt aus dem Drucker. *Drucker einrichten…* öffnet die Windows-Druckereinstellungen, ohne zu drucken; dort gewählter Drucker, Papierformat und Ausrichtung werden übernommen. Die Leiste gehört fest zur Vorschau: `Strg+Umschalt+P` öffnet die Vorschau mit dem Fokus in der Leiste, ihr **×** oder `Esc` schließt die ganze Vorschau und kehrt zur normalen Ansicht zurück. Die Auswahl bleibt gespeichert. In einem schmalen Fenster wird zuerst die Druckerliste schmaler; danach wandern *Drucker einrichten…*, *PDF…* und *Drucken…* in ein Menü hinter **»**. Papierformate außerhalb der Liste werden noch nicht unterstützt; liefert der Druckerdialog eines, behält mdVü das in der Leiste eingestellte Format.
- **Zoom:** Solange die Druckvorschau zu sehen ist, gilt ihr der Zoom-Eintrag in der Statuszeile: *Ganze Seite* (Vorgabe — das ganze Blatt ist zu sehen), *Seitenbreite* oder ein fester Prozentwert. Beide Fit-Stufen folgen der Fenstergröße; `Strg`+Mausrad bzw. `Strg`+`+`/`-` zoomen frei. Die Wahl bleibt gespeichert.
- **Natives PDF:** *Ansicht → Als PDF exportieren* erzeugt ein echtes Vektor-PDF mit kopierbarem Text und einem Lesezeichen-Baum aus den Überschriften des Dokuments. Die Dateien sind in der Regel kleiner als bei „Drucken als PDF“ über einen Druckertreiber.
- **Kompakte Bilder im PDF:** Fotos, die viel feiner sind, als sie auf der Seite erscheinen, werden beim Export auf 150 dpi verkleinert — das PDF wird dadurch deutlich kleiner. Screenshots und Diagramme bleiben verlustfrei. Die Auflösung lässt sich unter *Einstellungen → Drucken → Bilder im PDF* wählen (`print/pdfImageDpi`: `original`, `300`, `200`, `150`, `96`); der Druck auf Papier ist davon nicht betroffen.
- **Saubere Seitenumbrüche:** Beim Umbruch werden verwaiste Zeilen berücksichtigt — eine einzelne Absatzzeile bleibt nicht allein am Seitenende oder Seitenanfang stehen.
- **Überbreite Tabellen** werden automatisch eingepasst: Die Schrift wird maßvoll verkleinert (bis 70 %), was dann noch übersteht, wird am rechten Seitenrand abgeschnitten — die wichtigen Spalten also nach links stellen. Langtext-Spalten werden bei knappem Platz auf 30 % der Seitenbreite gedeckelt. Das bisherige Verhalten (alle Spalten auf die Seite quetschen) bleibt über die Einstellung `print/table/fit: squeeze` verfügbar.
- **Drucken** direkt aus der Ansicht mit `Strg+P`. Der Druckdialog startet mit Drucker und Papier aus der Seiteneinrichtung, Änderungen darin fließen in die Vorschau zurück.

Die Druck- und PDF-Ausgabe ist immer hell, unabhängig vom Dunkelmodus der Anzeige — ein dunkler Seitengrund würde Toner verschwenden und sich auf Papier schlecht lesen. Vorschau, Druck und PDF sind auf die ersten **200 Seiten** begrenzt; wird ein Dokument gekürzt, erscheint eine rote Meldung in der Statuszeile.

**Meldungen.** Meldungen erscheinen in der Statuszeile an der Stelle des Dateinamens: rote sind wichtig (in der Ausgabe fehlt etwas, oder etwas ist gescheitert) und stehen etwas länger, orange sind Hinweise, blaue bestätigen nur einen Tastendruck. Eine kleine Fahne am rechten Ende der Statuszeile öffnet die Liste der früheren Meldungen — alle roten und die letzten orangen; sie wird rot, solange es eine rote Meldung gibt, die Sie noch nicht angesehen haben.

## Zeilenumbrüche, Obsidian und Git

Standardmäßig folgt mdVü dem Markdown-Standard (CommonMark): Ein einfacher Zeilenumbruch innerhalb eines Absatzes wird zum Leerzeichen. Umbrochen wird nur, wo eine Zeile mit zwei Leerzeichen oder einem Backslash `\` endet. Programme wie Typora und Obsidian brechen dagegen an jeder Zeile um.

Liegt eine Datei in einem **Obsidian-Vault** (ein Ordner mit `.obsidian`), übernimmt mdVü dessen Einstellung *Strict line breaks* — die Notiz sieht aus wie in Obsidian. Für alle anderen Dateien schaltet `lineBreaks: newline` unter `document:` in der `settings.yaml` auf „jede Zeile ein Umbruch" um.

Die Statuszeile zeigt, wo eine Datei liegt: **Obs** für einen Obsidian-Vault, **Git** für ein Git-Repository, **Obs/Git**, wenn beide denselben Ordner haben. Ein Klick öffnet diesen Ordner in der Ordneransicht.

**Wikilinks** wie `[[Notiz]]` und Einbettungen wie `![[bild.png]]` löst mdVü in einem Vault auf wie Obsidian: über den Namen, irgendwo im Vault. `[[Notiz#Überschrift]]` öffnet die Notiz und springt zur Überschrift — ebenso ein Markdown-Link wie `[Details](notiz.md#installation)`. Ein Link auf ein Bild, etwa `[[foto.jpg]]`, öffnet die Datei nach einer Rückfrage in ihrer Standardanwendung; in den Verlauf (Zurück/Vor) kommt sie nicht. Ein PDF öffnet in der eigenen Ansicht von mdVü (siehe [PDF-Dateien](#pdf-dateien)). Einzelheiten stehen in der [Markdown-Referenz](markdown-support.de.md#wikilinks).

## HTML-Datei nach Markdown wandeln

> [!WARNING]
> Der Wandler ist eine Vorschau. Der Menübefehl, der Schalter `/convert` und das Format der `mdvu-converter.yaml` können sich bis zur endgültigen Version noch ändern, oder der Wandler entfällt wieder. Bitte nichts darauf aufbauen, was Bestand haben muss.

*Werkzeuge → HTML-Datei nach Markdown wandeln* macht aus einer Webseite, die auf dem Rechner gespeichert ist, eine Markdown-Datei. Erst die HTML-Datei wählen, dann den Speicherort – vorgeschlagen wird derselbe Ordner, damit relative Bilder und Links der Seite weiter stimmen –, danach öffnet mdVü die neue Datei sofort. Gelesen wird nur die gewählte Datei: nichts wird nachgeladen, Bilder und Links bleiben als Verweise stehen. Skripte, Stilangaben und Kommentare entfallen. Seiten, die ihren Inhalt erst per Skript aufbauen, wandeln sich schlecht – solche Seiten nach dem Laden im Browser als „Webseite, nur HTML“ speichern.

**Links innerhalb der Seite** funktionieren weiter, soweit Markdown das zulässt. Markdown kann nur Überschriften anspringen; ein Link auf eine Definition oder einen Absatz führt deshalb zur Überschrift des Abschnitts, in dem das Ziel steht, und ein Link auf ein Ziel vor der ersten Überschrift wird zu gewöhnlichem Text.

**Einstellungen für eine Seite.** Webseiten kennzeichnen Hinweise, Warnungen und Code-Sprachen jede auf ihre Art – HTML kennt dafür keinen Standard. Damit solche Feinheiten mitkommen, eine Datei `mdvu-converter.yaml` neben die HTML-Datei legen:

```yaml
callouts:            # element.klasse → Callout-Typ
  p.note: note
  p.warning: warning
  div.example: example
languages:           # Klasse an <pre>/<code> → Sprache des Codeblocks
  js: javascript
  idl: webidl
skip:                # diese Elemente ganz weglassen
  - div.advert
links:               # Adresse einer anderen Seite → ihre HTML-Datei in diesem Ordner
  - url: https://example.org/andere/
    file: andere.html
```

- Ein **Selektor** ist `element.klasse` oder nur der Klassenname für jedes Element; bei Klassennamen zählt Groß-/Kleinschreibung.
- **Callouts** gehen für Block-Elemente wie `p` und `div`, nicht innerhalb von Tabellen. Die Typen sind die, die mdVü von Obsidian kennt (`note`, `warning`, `example`, `tip`, `danger` …).
- **Sprachen** werden an `<pre>` und dem `<code>` darin gesucht; die üblichen `language-…`-Klassen erkennt mdVü ohne Eintrag.
- Mit **links** zeigt ein Link auf eine andere, ebenfalls gespeicherte Seite danach auf deren Markdown-Fassung (`andere.md`), samt der Überschrift, zu der sein Anker gehört. mdVü liest dafür die andere HTML-Datei; die Reihenfolge, in der man die Seiten wandelt, spielt deshalb keine Rolle – aber alle mit derselben Einstellungsdatei wandeln. Ein Link passt, wenn seine Adresse mit `url` beginnt. Fehlt die Datei, bleibt der Link, wie er ist.
- **skip** entfernt auch Elemente mitten im Text, etwa `a.logo` oder `img.icon`.

**Relative Links und Bilder.** Ist die Adresse der Seite bekannt, werden relative Ziele von Links und Bildern dagegen aufgelöst: aus `/images/a.svg` wird `https://example.org/images/a.svg`, damit sie auch aus der Markdown-Datei heraus irgendwohin führen. Die Adresse kommt aus `base:` oder, wenn das fehlt, aus dem `links`-Eintrag, dessen `file` die gerade gewandelte Seite ist – eine Einstellungsdatei, die die Seite selbst unter `links` aufführt, macht deren relative Links also zu absoluten. Links innerhalb der Seite (`#abschnitt`) und Ziele wie `mailto:` bleiben, wie sie sind; ein Link auf die Seite selbst ohne Anker behält die Adresse des Originals.

**Kopf und Hinweis.** Drei weitere Abschnitte geben jeder gewandelten Seite einen Kopf und einen Hinweis mit:

```yaml
base: https://example.org/doku/     # Adresse der Seite, wenn „links“ sie nicht nennt
vars:                               # eigene Werte, für alle Seiten
  herausgeber: Beispiel e.V.
frontmatter:                        # YAML-Kopf der Markdown-Datei
  title: "{{ title }}"
  source: "{{ url }}"
  tags: [referenz, beispiel]
banner:                             # Hinweis am Seitenanfang
  callout: info                     # optional; ohne Angabe ein normaler Absatz
  title: Inoffizielle Kopie         # optional, Titelzeile des Callouts
  position: after-title             # after-title (Standard) oder top
  text: |
    Gewandelt aus [{{ title }}]({{ url }}) am {{ date }}.
```

- **frontmatter** wird zum YAML-Kopf der Markdown-Datei, mit Ihren Schlüsseln in Ihrer Reihenfolge. Werte sind Texte oder Listen von Texten; Anführungszeichen setzt mdVü dort, wo YAML sie braucht.
- Der `text` des **Banners** ist Markdown und darf mehrere Absätze haben, aber keine Überschriften. `after-title` setzt ihn direkt hinter die erste Überschrift der Ebene 1 oder an den Anfang, wenn die Seite keine hat; `title` zählt nur zusammen mit `callout`.
- **Platzhalter** gelten in den Werten von `frontmatter` und im Banner: `{{ title }}` (der `<title>` der Seite, ersatzweise ihre erste Überschrift), `{{ url }}` (Adresse der Seite, leer, wenn unbekannt), `{{ file }}` (Name der HTML-Datei), `{{ date }}` (Tag der Wandlung) und `{{ retrieved }}` (Tag der letzten Änderung der HTML-Datei, beide als `JJJJ-MM-TT`), dazu jeder Name aus `vars`. Ein Name, den es nicht gibt, bricht die Wandlung mit einer Meldung ab.
- Ein `links`-Eintrag kann eigene `vars:` tragen, für Werte, die von Seite zu Seite verschieden sind, etwa den Stand, mit dem eine Seite gespeichert wurde.
- Filter und Bedingungen gehen ebenfalls, zum Beispiel `{{ snapshot[:7] }}` oder `{% if url %}…{% endif %}`. In der Einstellungsdatei gehört ein Wert, der mit `{{` beginnt, in Anführungszeichen.

Enthält die Einstellungsdatei einen Fehler, bricht die Wandlung mit einer Meldung ab, statt sie stillschweigend zu übergehen.

Dieselbe Wandlung gibt es auf der [Kommandozeile](#kommandozeile), für Skripte, die einen Satz Seiten neu aufbauen.

## Dunkelmodus

*Ansicht → Dunkelmodus* schaltet die komplette Oberfläche samt Dokument um. Die Einstellung wird gemerkt.

Der Dunkelmodus im Dokument ist vollständig CSS-getrieben: Das eingebaute dunkle Stylesheet wird über das helle gelegt. Das ist wichtig, sobald man eigenes CSS schreibt — [Anpassen per CSS](css-customizing.de.md) erklärt, warum eine nur für den Dunkelmodus gesetzte Farbe beim Zurückschalten „hängenbleiben“ kann.

## Frontmatter

*Ansicht → Frontmatter anzeigen* blendet den YAML-Kopf am Dateianfang ein oder aus; die Einstellung wird gemerkt. Ist er ausgeblendet, bleibt an seiner Stelle eine einzelne Zeile stehen — `--- Frontmatter (5 Zeilen) ---` —, damit erkennbar bleibt, dass die Datei einen hat; ein Klick auf die Zeile blendet ihn wieder ein. Solange Sie durch Suchtreffer gehen (Einheit `HIT`), steht das Frontmatter immer vollständig da, ein Treffer darin bleibt also nie unsichtbar. Druck, Vorschau und PDF lassen ein ausgeblendetes Frontmatter ganz weg. Neben dem YAML-Kopf zwischen `---`-Zeilen erkennt mdVü auch den TOML-Kopf zwischen `+++`-Zeilen, wie ihn Hugo und Zola verwenden; er wird genauso gezeigt und ausgeblendet, seine Eigenschaften zählen für Tags, Aliase und `[ ]` in der Suche aber noch nicht.

## Screenreader

mdVü zeichnet das Dokument selbst, und Screenreader (NVDA, JAWS, Windows-Sprachausgabe) können diese Ansicht noch nicht lesen. Bis dahin öffnet `Strg+Umschalt+B` (*Ansicht → Im Browser lesen*) das aktuelle Dokument als Webseite im Standardbrowser — mit Überschriften, Listen, Tabellen und Links, mit denen jeder Screenreader gut umgehen kann. Die Seite wird in einem temporären Ordner abgelegt; nichts verlässt Ihren Rechner. Ordnerbaum und Gliederung funktionieren bereits mit Screenreadern: Sie sagen den Namen der gewählten Datei bzw. Überschrift an.

## Darstellung anpassen

Über *Ansicht → CSS* lässt sich in einem Editor-Fenster ein eigenes Stylesheet bearbeiten, das über die eingebauten Vorgaben gelegt wird. Damit können z.B. Schriftart, Schriftgröße, Farben und Abstände angepasst werden. Die Datei (`user.css`) liegt im Einstellungsordner und bleibt über Updates hinweg erhalten. `Strg+S` speichert, beim Schließen des Fensters wird ohnehin gespeichert.

Beim ersten Start ist sie mit einem Kommentar und einer Zeile vorbelegt:

```css
@import "builtin:default.css";
```

Diese Zeile ist der Schalter für das eingebaute Design. Bleibt sie stehen, legen sich die eigenen Regeln darüber. Wird sie aus einer nicht-leeren `user.css` entfernt, lädt mdVü weder das Standard-Stylesheet noch dessen dunkles Gegenstück — dann gestaltet man von Null an.

Wichtig zu wissen: mdVü unterstützt bewusst nur eine **Teilmenge** von CSS — nicht alles, was ein Browser mit HTML5 kann. Der Umfang ist absichtlich klein gehalten, denn genau daraus bezieht mdVü seine Geschwindigkeit und seinen geringen Speicherbedarf. Tipp: Schriftgrößen in `pt` angeben, dann skaliert die Anzeige sauber mit der Bildschirm-DPI.

Die vollständige Referenz mit durchgerechneten Beispielen steht in [Anpassen per CSS](css-customizing.de.md).

## Einstellungen

*Hilfe → Einstellungen*, das Zahnrad in der Leiste oder `Strg+,` öffnen das Einstellungsfenster — eines für alle Dokumentfenster; es steht vor dem Fenster, aus dem es zuletzt geöffnet wurde. Es zeigt jede Einstellung mit einer kurzen Erklärung, nach Themen gruppiert; selten gebrauchte folgen am Ende jeder Gruppe unter *Erweitert*. Änderungen wirken sofort und werden gleich gespeichert — wo eine Einstellung erst beim nächsten Dokument, in neuen Fenstern oder nach einem Neustart greift, steht es dabei. `↺` stellt die Vorgabe wieder her.

**Sprache:** mdVü gibt es auf Englisch, Deutsch und Französisch. *Sprache* oben im Einstellungsfenster legt die Sprache der Oberfläche fest; als Vorgabe folgt sie der Anzeigesprache von Windows, ein Wechsel gilt nach einem Neustart. Das eingebaute Handbuch (`F1`) gibt es auf Englisch und Deutsch.

**Eine Einstellung finden:** Beim Öffnen steht der Cursor im Filterfeld oben. Ein paar Buchstaben tippen, und es bleiben nur die passenden Einstellungen. Jedes getippte Wort muss passen; gesucht wird im Namen, in der Erklärung, im Schlüssel (etwa `print/table`) und in den Wahlmöglichkeiten einer Liste. Ein Wort, das auf eine Gruppenüberschrift passt, zeigt die ganze Gruppe, und `"zwei Wörter"` sucht die Wörter zusammen.

**Mit der Tastatur:** `↓` (oder `Enter`) führt aus dem Filter in die Liste. Die Pfeiltasten gehen dann von Einstellung zu Einstellung; die aktuelle ist hervorgehoben, und die Statuszeile zeigt `SETTING 3/27`. `Enter` oder `Tab` führen in die Bedienelemente dieser Einstellung — `Tab` wechselt zwischen ihnen, die Leertaste schaltet ein Kästchen oder eine Option um, und die Statuszeile zeigt `EDIT`. `Enter` oder `Esc` führen zurück in die Liste; in einem einzeiligen Textfeld übernehmen auch `↑` und `↓` die Eingabe und gehen zur nächsten Einstellung. `Esc` in der Liste führt zurück in den Filter. Im Filter leert `Esc` zuerst den Text, ein zweites `Esc` schließt das Einstellungsfenster.

### Die Einstellungsdatei

Hinter der Seite liegt alles im Einstellungsordner:

```
%APPDATA%\m3worksde\mdVu
```

Im [portablen Modus](#portabel-nutzen) ist es stattdessen der Programmordner. Darin liegen `settings.yaml` (die Einstellungen), `state.yaml` (was mdVü sich selbst merkt: zuletzt benutzte Dateien, Fenstergröße, die Lizenz-Bestätigung), `user.css` (das eigene Stylesheet), `favorites.yaml` (die Favoriten), `tags.yaml` (die eigenen Tags) und der Ordner `notes` (die [Notizen](#notizen)). Ein Klick auf den Pfad der `settings.yaml` im Einstellungsfenster zeigt die Datei im Explorer.

Werte werden sofort geschrieben — mdVü verliert bei einem Absturz keine Einstellung. Die `settings.yaml` darf von Hand bearbeitet werden, auch während mdVü läuft: bevor es eine eigene Änderung speichert, liest es die Datei neu, Ihre Änderung bleibt also erhalten. Eigene Kommentare bleiben allerdings nicht stehen — mdVü schreibt die Datei neu, mit einer kurzen Beschreibung über jedem Wert. Gespeichert werden nur Werte, die vom Standard abweichen; eine gelöschte Zeile heißt: der Standard gilt wieder. Enthält die Datei einen Fehler, startet mdVü mit Standardwerten und überschreibt sie nicht.

Die Schlüssel sind hierarchisch: jeder Teil vor einem Schrägstrich ist eine Gruppe in der Datei. `document/tableImageMaxWidth` auf 600 sieht also so aus:

```yaml
document:
  # Largest width of an image in a table cell, for images without a width of
  # their own. 0 = natural size.
  # 16..4000 px, 0 = off. Default: 400
  tableImageMaxWidth: 600
```

Die Einstellungen, die man kennen sollte (`settings.yaml`):

| Schlüssel | Bedeutung |
|---|---|
| `document/showChanges` | beim Neuladen nach einer Änderung durch ein anderes Programm zeigen, was sich geändert hat (`true`, Standard), oder einfach neu laden (`false`) — siehe [Sehen, was sich geändert hat](#sehen-was-sich-geändert-hat) |
| `document/compareView` | wie ein selbst gestarteter Vergleich erscheint: `inline` (Standard, in einer Ansicht) oder `split` (nebeneinander) |
| `document/showRemoved` | entfernte Blöcke und Wörter in der Änderungsanzeige: `fade` (Standard: 5 Sekunden nach dem automatischen Neuladen ausgeblendet), `show` (immer) oder `hide` (nie) |
| `document/showFrontmatter` | YAML-Kopf vollständig zeigen (`true`, Standard) oder auf eine Zeile einklappen — geschrieben von *Ansicht → Frontmatter anzeigen* |
| `document/lineBreaks` | Zeilenumbrüche außerhalb eines Obsidian-Vaults: `standard` (Standard, Markdown-Standard) oder `newline` (jeder Zeilenumbruch bricht um, wie in Typora). Im Vault gilt dessen eigene Einstellung. Wirkt beim nächsten Start |
| `document/tableImageMaxWidth` | größte Breite eines Bildes in einer Tabellenzelle in Pixeln (Standard 400); `0` zeigt Bilder in ihrer natürlichen Größe. Gilt nur für Bilder ohne eigene Breitenangabe (`![[bild.png\|300]]`). Wirkt beim nächsten Start |
| `start/page` | Seite beim Start, als Link wie `mdvu:open?uri=m3-mdvu:start.md&nav=links` — jede Datei oder Seite geht, z.B. `mdvu:open?uri=C:/Notizen/Index.md`. Leer bedeutet die Willkommensseite; nach der ersten Sitzung, in der Sie eine Datei geöffnet haben, trägt mdVü einmalig die Startseite ein und ändert den Wert danach nie wieder. Eine per Kommandozeile übergebene Datei (Doppelklick im Explorer) hat immer Vorrang |
| `open/inOpenVault`, `open/inShownFolder`, `open/loose`, `open/other` | was geschieht, wenn mdVü schon läuft und eine Datei oder ein Ordner von außen geöffnet wird — ein Schlüssel je Fall: liegt in einem im Fenster offenen Vault oder Repository; liegt im Ordner der Ordneransicht; liegt in keinem Vault oder Repository; liegt in einem Vault oder Repository, das nicht offen ist. Werte: `match` (in das Fenster, auf das der Fall zutrifft), `reuse` (ins zuletzt benutzte Fenster), `loose` (in das Fenster, das eine Datei außerhalb jedes Vaults oder Repositorys zeigt, sonst ein neues), `window` (neues Fenster), `instance` (ein eigenes mdVü). Standard: `match`, `match`, `loose`, `window` |
| `open/quickOpenFolder` | was die Wahl eines Ordners im *Schnell öffnen* (`Strg+O`) tut: `browse` (Standard) betritt ihn in der Liste, `open` zeigt die Ordnerseite. Wirkt beim nächsten Start |
| `folderTree/hideSystem` | den Windows-Ordner und versteckte Systemordner an der Laufwerkswurzel (`$Recycle.Bin`, `System Volume Information` …) in der Ordneransicht ausblenden und nicht durchsuchen. `true` (Standard) oder `false` |
| `folderTree/fullDepth` | Ordner, die die Ordneransicht wie einen Vault auf allen Ebenen prüft, durchsucht und beobachtet — Pfade durch Semikolon getrennt, z.B. `C:\Notizen;D:\Projekte`. Gilt für jeden eingetragenen Ordner und alles darin. Auch über das Kontextmenü eines Ordners (*Immer alle Ebenen prüfen*). Standard leer |
| `folderTree/hideDot` | Dateien und Ordner, deren Name mit einem Punkt beginnt (`.git`, `.obsidian`, `.trash` …), in der Ordneransicht ausblenden; mdVü schaut dann auch nicht hinein, das hält große Vaults und Repositories schnell. `true` (Standard) oder `false`. Wirkt beim nächsten Start |
| `folderTree/showPdf` | PDF-Dateien in der Ordneransicht neben den Markdown-Dateien zeigen; mdVü öffnet sie in seiner eigenen Ansicht. `true` (Standard) oder `false` |
| `search/pdfTextCache` | den Text, den Suchen in Dateien aus PDFs liest, in einem Cache auf diesem Rechner ablegen (höchstens 200 MB, unverschlüsselt im Benutzerprofil, nie für PDFs mit Passwort): `false` (Standard) oder `true` |
| `appearance/language` | Sprache der Oberfläche: `system` (Vorgabe, folgt Windows), `en`, `de` oder `fr`; gilt nach einem Neustart |
| `appearance/theme`, `appearance/mode` | benanntes Stylesheet und hell/dunkel/System — wird vom Dark-Mode-Befehl geschrieben |
| `print/paper` | Papierformat: `A3`, `A4` (Standard), `A5`, `A6`, `Letter`, `Legal` — wird von der Seiteneinrichtung geschrieben |
| `print/orientation` | `portrait` (Hochformat, Standard) oder `landscape` (Querformat) |
| `print/printer` | Druckername; leer bedeutet den Windows-Standarddrucker |
| `print/table/fit` | wie überbreite Tabellen eingepasst werden: `shrink` (Standard) oder `squeeze` |
| `print/table/maxColPct` | maximale Breite einer Langtext-Spalte in Prozent der Seite (Standard 30) |
| `print/table/minFontPct` | wie weit die Schrift beim Einpassen schrumpfen darf, in Prozent (Standard 70) |
| `print/pdfImageDpi` | Auflösung, auf die Bilder beim PDF-Export verkleinert werden: `original` (nicht verkleinern), `300`, `200`, `150` (Standard), `96` |
| `print/pdfJpegQuality` | Qualität verkleinerter Fotos, 50–100 (Standard 85) |
| `performance/textCache/minMB`, `performance/textCache/maxMB` | Speicher für den Textcache in MB (Standard 8 und 16): bis zum unteren Wert wird nichts verworfen, der obere ist eine feste Obergrenze (`0` = keine). Ein größerer Cache hält Seiten schnell, zu denen Sie zurückkehren. Wirkt beim nächsten Start |
| `performance/textCache/idleMinutes` | nach so vielen Minuten ohne Navigation schrumpft der Textcache einen Schritt, höchstens bis zur Mitte zwischen beiden Werten; ein liegengelassenes Fenster gibt so Speicher zurück (Standard 5, `0` = aus) |
| `performance/imageCache/maxMB` | Speicher für dekodierte Bilder in MB (Standard 64, mindestens 8). Bilder werden in der Größe gehalten, in der sie erscheinen; Scrollen und die Rückkehr zu einer Seite dekodieren sie nicht erneut. Wirkt beim nächsten Start |
| `performance/images/wicDecoder` | PNG und JPEG mit dem Bild-Decoder von Windows dekodieren, das ist deutlich schneller (Standard `true`); `false` nimmt die bisherigen eingebauten Decoder — ein Ausweg, falls ein Bild falsch aussieht |
| `performance/emojiCache/diskMB` | Größengrenze in MB für die Datei, in der mdVü einmal gezeichnete Farb-Emojis aufbewahrt (Standard 16, `0` = aus). Ein Emoji zum ersten Mal zu zeichnen kostet einige Millisekunden; mit der Datei zeichnet ein Neustart sie nicht erneut. Die Datei liegt in `%LOCALAPPDATA%\m3worksde\cache\emoji` (portabel: `cache\emoji` neben dem Programm) und darf jederzeit gelöscht werden. Wirkt beim nächsten Start |
| `performance/resize/budgetMs`, `performance/resize/settleMs`, `performance/resize/refreshMs` | Zeitverhalten des Neuumbruchs während der Größenänderung des Fensters |
| `developer/footerWindowSize` | die Fenstergröße (`w: … h: …`) als ersten Eintrag der Statuszeile zeigen — eine Hilfe für Screenshots und Tests. `false` (Standard) oder `true`. Wirkt beim nächsten Start |

Was mdVü sich selbst merkt (`state.yaml`, nicht zum Bearbeiten gedacht):

| Schlüssel | Bedeutung |
|---|---|
| `folder/current` | Ordner, der beim nächsten Start wiederhergestellt wird |
| `mru/files`, `mru/folders` | zuletzt benutzte Dateien und Ordner |
| `view/zoom` | Zoom des Dokuments in Prozent (Standard 100); es gilt die nächstgelegene Stufe — geschrieben beim Zoomen |
| `window/size` | Fenstergröße vom letzten Mal als `Breite,Höhe,maximiert` (bei 100 % Skalierung); die Position bleibt Windows überlassen. Daneben führt mdVü je Bildschirmgröße einen Eintrag, etwa `window/size.2560x1440` — jeder Ihrer Bildschirme bekommt so seine eigene Größe zurück |

## Grenzen

mdVü hat einige bewusst gesetzte harte Grenzen. Sie sorgen dafür, dass eine ungewöhnliche Datei das Programm nicht einfrieren kann:

| Grenze | Wert | Was passiert |
|---|---|---|
| Dateigröße | 50 MB | nur der Anfang wird angezeigt, mit gelbem Banner am Dokumentkopf |
| Seiten in Vorschau / Druck / PDF | 200 | die Ausgabe wird gekappt, mit Hinweis in der Statuszeile |
| Einzelner Absatz | 100 KB | ein überlanger Absatz wird geteilt (betrifft generierte Dateien, nicht von Hand geschriebenen Text) |
| Suchen in Dateien | 500 Dateien | die Trefferliste endet dort, mit dem Hinweis, die Suche einzugrenzen |
| Ordneransicht, vorab geprüft | 2 Ebenen unter jedem Ordner | Ordner ohne Fund bleiben sichtbar, leere erscheinen nach dem Aufklappen blass; Baumsuche und Filter gehen 2 Ebenen unter den geöffneten Ordner; keine Grenze in einem Obsidian-Vault oder Git-Repository |

## Tastaturkürzel

| Taste | Funktion |
|---|---|
| `Strg+O` | Schnell öffnen: Datei per Name oder Alias (nochmal im Feld: nächster Bereich) |
| `Strg+Umschalt+O` | Datei öffnen (Dialog) |
| `Strg+N` | Neues Fenster mit dem aktuellen Dokument |
| `F1` | Handbuch |
| `Strg+F` | Suche im Haupt-Pane |
| `F3` / `Umschalt+F3` | Nächster / vorheriger Treffer im Haupt-Pane |
| `Strg+F3` | Suche im fokussierten Bereich ein/aus (inkl. Ordneransicht und Gliederung) |
| `Strg+Q` / `Strg+Umsch+F3` | Diesen Ordner filtern: nur die aktuelle Ebene von Ordneransicht oder Gliederung (nochmal im Feld: Obsidian-Art) |
| `Strg+Umschalt+F` | Suchen in Dateien (gefilterte Ordneransicht, Ordner, Vault/Repository, Favoriten; nochmal im Feld: nächster Bereich) |
| `Esc` | Zurück ins Suchfeld; im Feld: Suchstreifen schließen / Hervorhebungen wegräumen / zurück zum Scrollen |
| `0` / `1` / `F7` | Dokument: Scrollen / Caret / umschalten |
| `L` / `H` / `C` | Dokument: mit den Pfeiltasten durch Links / Suchtreffer / Änderungen |
| `Tab` / `Umschalt+Tab` | Dokument: nächster / voriger Link |
| `Eingabe` | Dokument: aktivem Link folgen |
| `Strg+C` | Dokument: Auswahl kopieren — als Text und mit Formatierung für Word, Outlook & Co. Bilder gehen als Verweis auf die Originaldatei mit (im Originalformat); Word bettet sie beim Einfügen ein. In einer Tabelle sind die Zellen durch Tabulatoren getrennt, angeschnittene Zeilen werden mit leeren Zellen aufgefüllt, so bleiben die Spalten in Excel an ihrem Platz; die formatierte Fassung ist eine Tabelle nur aus den markierten Zeilen |
| `Strg+Umschalt+C` | Dokument: Auswahl als Markdown kopieren |
| Rechte Maustaste | Dokument: Menü mit Kopieren, Als Markdown kopieren, Zurück und Vor; in einer Tabelle zusätzlich die drei Einträge *Tabelle als … kopieren* |
| *Kopieren* am Codeblock | Erscheint oben rechts, solange die Maus über einem Codeblock steht; kopiert den ganzen Code als reinen Text |
| *Kopieren ▾* an einer Tabelle | Erscheint oben rechts, solange die Maus über einer Tabelle steht; kopiert die ganze Tabelle als Markdown, als Text (Tab-getrennt, für Excel) oder als HTML (formatiert für Word, Outlook & Co.) |
| `Strg+Mausrad` | Dokument: Zoom (50–200 %). Ein Klick auf den Zoomwert im Footer bietet alle Stufen an; der Zoom bleibt für den nächsten Start erhalten |
| `F5` | Dokument neu laden (beendet die Änderungsanzeige) / auf der Trefferliste neu suchen |
| `F6` | Zwischen Bereichen wechseln (Baum / Dokument / Editor / Notizen) |
| `Strg+Umschalt+E` | Zur Ordneransicht |
| `Alt+←` / `Alt+→` | Zurück / Vorwärts (auch `AltGr+←` / `AltGr+→`, einhändig neben den Pfeiltasten) |
| Maus-Seitentasten | Zurück / Vorwärts |
| `F10` / `Alt` | Menüleiste per Tastatur: `←`/`→` wählen das Menü, `Enter` öffnet es, `↑`/`↓` + `Enter` führen einen Eintrag aus, ein Buchstabe springt dorthin, `Esc` geht zurück. `Alt`+Anfangsbuchstabe öffnet ein Menü direkt |
| `Strg+D` | Aktuellen Ordner als Favorit aufnehmen/entfernen |
| `Strg+Umschalt+D` | Favoriten anzeigen |
| `Strg+M` | Aktuelle Stelle, Markierung oder Link in die Notizen aufnehmen |
| `Strg+Umschalt+M` | Notizen zeigen, mit dem Fokus darin; steht er schon dort: ausblenden |
| `Strg+,` | Einstellungen |
| `Strg+1` | Markdown-Ansicht |
| `Strg+2` | Quelltext-Ansicht |
| `Strg+3` | Dokument und Quelltext nebeneinander; beide scrollen gemeinsam, außer *Ansicht → Dokument und Quelltext koppeln* ist aus; Rechtsklick auf eine Markierung → *Im Quelltext zeigen* / *Im Dokument zeigen* markiert dieselbe Stelle auf der anderen Seite |
| `Strg+Umschalt+Leertaste` | Aktiven Bereich der Nebeneinander-Ansicht maximieren bzw. zurück (auch: Doppelklick auf seinen Kopf) |
| `Strg+F2` | Druckvorschau (`Esc` schließt sie) |
| `Strg+P` | Drucken |
| `Strg+Umschalt+P` | Druckvorschau mit dem Fokus in der Seiteneinrichtung |
| `Strg+Umschalt+B` | Dokument im Browser lesen (für Screenreader) |

## Kommandozeile

```
mdvu.exe "C:\Notizen\Liesmich.md"   Datei öffnen
mdvu.exe "C:\Notizen"               Ordner öffnen
mdvu.exe /print "Liesmich.md"       Druckvorschau öffnen
mdvu.exe /pdf "Liesmich.md"         als PDF exportieren (mit Speichern-Dialog)
mdvu.exe -accepteula                Lizenz ohne Rückfrage bestätigen
mdvu.exe /convert seite.html        HTML-Datei nach Markdown wandeln, ohne Fenster
```

Der erste Parameter darf eine Datei oder ein Ordner sein; eine Datei wird geöffnet, ein Ordner in der Ordneransicht gezeigt. Auf diesem Weg funktioniert auch die Explorer-Verknüpfung.

Läuft mdVü schon, kann eine Datei oder ein Ordner stattdessen im offenen Fenster landen — siehe *mdVü läuft schon* unter [Dateien öffnen](#dateien-öffnen) und die Einstellungen `open/…`. `/print` und `/pdf` starten immer ein eigenes mdVü, auch wenn schon eines läuft; sie stehen hinter *Print with mdVü* und *Export as PDF with mdVü* im Kontextmenü des Explorers. `/pdf` fragt im Speichern-Dialog nach dem Ziel und schließt das Fenster danach – zum unbeaufsichtigten Erzeugen von PDFs in einem Skript eignet es sich deshalb nicht.

`/convert` schreibt die Markdown-Datei neben die HTML-Datei (`seite.md`) oder an den Pfad, der als zweiter Parameter angegeben ist, und endet dann, ohne ein Fenster zu öffnen: Exitcode 0 heißt gewandelt, 1 Wandlung fehlgeschlagen, 2 Aufruf unvollständig oder Datei fehlt. Eine `mdvu-converter.yaml` neben der HTML-Datei gilt wie beim Menübefehl – siehe [HTML-Datei nach Markdown wandeln](#html-datei-nach-markdown-wandeln). Der Wandler ist eine Vorschau; der Schalter kann sich ändern oder entfallen. mdVü ist ein Fensterprogramm; ein Skript sollte deshalb ausdrücklich darauf warten, in PowerShell etwa mit `Start-Process mdvu.exe -ArgumentList '/convert','seite.html' -Wait -PassThru`.

`-accepteula` ist für unbeaufsichtigte Installationen gedacht, wo der Erststart-Dialog im Weg wäre — es hinterlegt die Bestätigung genauso, wie es ein Klick auf *Akzeptieren* täte.

## Fehlersuche

**Ein Doppelklick auf eine `.md`-Datei öffnet weiterhin das alte Programm.**
Windows merkt sich für Dateitypen eine eigene Benutzerentscheidung, die Vorrang vor der Registrierung einer Anwendung hat. Rechtsklick auf die Datei → *Öffnen mit* → *Andere App auswählen* → mdVü → *Immer*. Danach sitzt die Verknüpfung.

**Ein Bild im Dokument wird nicht angezeigt.**
mdVü löst relative Bildpfade gegen den Ort des Dokuments auf — das Bild muss von dort aus erreichbar sein. Bilder aus dem Internet werden nicht geladen, das Programm hat überhaupt keinen Netzwerkzugriff. Unterstützt sind die üblichen Windows-Formate (PNG, JPEG, GIF, BMP, TIFF, SVG); eine unlesbare Datei wird übersprungen, nicht gemeldet.

**Meine CSS-Regel greift nicht.**
Die häufigsten Ursachen: eine Einheit, die die Engine nicht auflösen kann (`pt`, `px`, `mm`, `cm` oder `in` verwenden — *nicht* `em` oder `%` für Größen), ein Selektor für etwas, das das Dokument gar nicht erzeugt, oder eine aus der `user.css` entfernte `@import`-Zeile. Die [CSS-Dokumentation](css-customizing.de.md) enthält genau dafür eine Checkliste.

**Am Bildschirm sieht es richtig aus, auf Papier nicht.**
Druck, Vorschau und PDF benutzen ein eigenes Stylesheet und sind immer hell. Regeln, die nur im Dunkelmodus-Block stehen, wirken dort nicht.

**Das Fenster ist dunkel, das Dokument blieb weiß** (oder umgekehrt).
Dunkelmodus einmal aus- und wieder einschalten. Bleibt es dabei, ist das eine Meldung wert — bitte dazuschreiben, ob es direkt nach dem allerersten Start auftrat.

**Das Programm ist abgestürzt.**
mdVü schreibt `mdvu.crash.log` neben die ausführbare Datei — nach einer normalen Installation ist das `%LOCALAPPDATA%\Programs\mdVu`. Ist dieser Ordner schreibgeschützt (etwa eine portable Kopie unterhalb von *Programme*), landet die Datei stattdessen in `%TEMP%\{mdvu.exe}` — den Ordner in die Adresszeile des Explorers tippen, um dorthin zu gelangen. Die Datei enthält Fehlerort und Code-Adressen, keine Dokumentinhalte. Verschickt wird nichts — ob du sie einsendest, entscheidest du allein; sie erhöht die Chance auf eine Korrektur erheblich.

### Performance-Seite

*Hilfe → Performance* zeigt, was mdVü in der laufenden Sitzung gemessen hat: wie lange Seiten zum Laden und bis zur Anzeige brauchten (letzte Seite, Schnitt der letzten zehn, ganze Sitzung), wie viel davon auf Bilder entfiel, wie lange das Einlesen eines Obsidian-Vaults dauerte, und zu den letzten zehn Seiten jeweils Größe, Bilder, Chunks und Layout-Elemente. Darunter stehen die Zwischenspeicher und der belegte Speicher. `F5` aktualisiert die Werte. Die Seite eignet sich als Anhang, wenn Sie melden, dass etwas langsam wirkt.

### Diagnose-Seite

*Hilfe → Diagnose* zeigt den Verlauf der laufenden Sitzung – jeden Ort, zu dem Zurück führt, samt der dafür abgelegten Leseposition – und die Ordner, die mdVü verwendet (Einstellungen, Ordneransicht, temporäre Dateien, Cache). Ein Klick auf einen Pfad zeigt ihn nach einer Rückfrage im Explorer. `F5` aktualisiert die Seite. Wie die Performance-Seite ist sie zum Nachsehen bei einem Problem gedacht oder als Anhang zu einer Fehlermeldung.

## Deinstallieren

**Mit dem Setup installiert:** *Einstellungen → Apps → mdVü → Deinstallieren*. Das entfernt das Programm, die installierte Dokumentation, die Startmenü-Einträge und die Dateiverknüpfung. Ihre Einstellungen bleiben, falls Sie wieder installieren.

**Ohne Setup:** `mdvu.exe` löschen — war sie für `.md`-Dateien registriert, vorher *Datei → Markdown-Registrierung entfernen*.

Wer auch den Rest entfernen möchte:

- den Einstellungsordner `%APPDATA%\m3worksde\mdVu` (Einstellungen, Favoriten, Tags, Notizen und die eigene `user.css`)
- den Registry-Schlüssel `HKCU\Software\m3worksde\mdVu` (die Lizenz-Bestätigung)

Mehr fasst mdVü nie an. Im [portablen Modus](#portabel-nutzen) genügt es, den Programmordner zu löschen — außer beim Entfernen der Registrierung einer früher installierten Kopie wurde nichts anderswo geschrieben.

---

*mdVü wird kostenlos und „wie besehen“ („AS IS“) bereitgestellt; eine Gewährleistung für Fehlerfreiheit oder Eignung für einen bestimmten Zweck wird nicht übernommen. Siehe [LICENSE](../LICENSE.md).*
