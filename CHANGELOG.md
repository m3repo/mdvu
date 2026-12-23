# Changelog

*[Deutsche Version](CHANGELOG.de.md)*

All notable changes to mdVü are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions are `Major.Minor.Patch`, and the fourth number in the file version of the EXE is the build counter.

## [1.2.0-rc.1] — 2026-12-23

The release candidate for 1.2: if nothing serious turns up, this becomes the final version. New since Beta 2 are the notes. Everything said about Beta 1 below still applies — **for trying it out, please use the portable ZIP** (`mdvu-1.2.0-rc.1-portable.zip`). Please report anything odd at [Issues](https://github.com/m3repo/mdvu/issues).

### Added

- **Notes:** `Ctrl+M` collects the current place, a selected passage or a link in a side bar on the right, `Ctrl+Shift+M` shows and hides it. Add your own text with simple formatting and keep several notes. Noted passages are highlighted in documents and PDFs, and the context menu leads back to the note. Notes are Markdown files in the settings folder; your documents are never changed. See [Notes](docs/manual.md#notes).
- **PDF:** black-and-white scans in the JBIG2 format are shown. If a page contains an image mdVü cannot show completely, a strip above it says so.
- **Settings window:** a click on the path of `settings.yaml` shows the file in Explorer.

### Changed

- **Open dialog:** lists Markdown, text and PDF files by default.
- **Links to other file types:** a link in a document to a file mdVü does not show itself (such as `.docx` or `.exe`) opens it in its default application, and only after you confirm.

### Fixed

- mdVü could crash when closing.
- Some PDFs failed to open with “Object n not found”.
- A number typed in the settings window was lost if the window was closed without pressing `Enter`.

## [1.2.0-beta.2] — 2026-12-15

The second preview of 1.2 brings PDF files into mdVü. Everything said about Beta 1 below still applies — **for trying out the beta, please use the portable ZIP** (`mdvu-1.2.0-beta.2-portable.zip`). Please report anything odd at [Issues](https://github.com/m3repo/mdvu/issues).

### Added

- **PDF files in mdVü:** PDFs open in a view of their own, right in the window — from the folder view, quick open, drag & drop, the command line or a link (also `[[report.pdf]]` in a vault, and `#page=12`). Zoom, back and forward to the same page, encrypted PDFs, reload when the file changes. The folder view lists PDFs next to the Markdown files (`folderTree/showPdf`). See [PDF files](docs/manual.md#pdf-files).
- **Searching in a PDF** (`Ctrl+F`, `F3`), with the hits highlighted on the page.
- **Selecting and copying text in a PDF** with the mouse.
- **Search in files reads PDFs:** hits show their page and open the PDF at exactly that hit. Conditions such as `pages:1-3` or `role:heading` narrow the hits. *Remember the text of PDFs* (`search/pdfTextCache`, off by default) keeps the text in a cache on your computer, so that repeated searches are fast. See [Search in files](docs/manual.md#search-in-files).

### Changed

- **License text:** the list of third-party components is now generated from the program itself and starts with an overview.

### Fixed

- Closing mdVü while a search in files was running could crash it.

## [1.2.0-beta.1] — 2026-12-08

A preview of 1.2: mdVü is now a 64-bit program, and a lot changed under the hood. Please report anything odd at [Issues](https://github.com/m3repo/mdvu/issues).

> [!WARNING]
> **For trying out the beta, please use the portable ZIP** (`mdvu-1.2.0-beta.1-portable.zip`): unpack it into a folder of its own; it keeps its settings there and leaves an installed 1.1 untouched.
>
> **The setup replaces an installed 1.1.** Going back means uninstalling the beta and installing 1.1 again. In addition, the first start of the beta – installed, or the bare EXE without the portable ZIP – **moves the settings for good** from `%APPDATA%\m3Works\mdVu` to `%APPDATA%\m3worksde\mdVu` (see *Changed*). mdVü 1.1 no longer finds them there and starts with default settings; moving the folder back by hand restores them.

### Added

- **Document and source side by side** (`Ctrl+3`): both scroll together (*View → Couple document and source*), and *Show in source* / *Show in document* in the right-click menu brings the selected text into view on the other side. `Ctrl+Shift+Space` or a double-click on a pane header maximizes one side. See [Views and windows](docs/manual.md#views-and-windows).
- **Comparing side by side:** a comparison can show the earlier version on the left and the current one on the right, scrolling together, with search and the reading unit *Changes* on both sides.
- **Just start typing in the folder view or outline:** the selection jumps to the next visible matching entry, matches are highlighted, `F3` goes on. `Ctrl+Q` filters only the current level (the folder you are in, or one level of headings). See [Folder view and search](docs/manual.md#folder-view-and-search).
- **Copying tables:** a *Copy* button on every table (Markdown, tab-separated text, HTML), the same entries in the right-click menu; `Ctrl+C` on a selection inside a table copies the cells as text with tabs and as an HTML table.
- **Folder view as deep as you like:** folders expand without a depth limit. Outside a vault or repository, search and filter look two levels deep; *Search all levels* lifts that, and *Always scan all levels* in the context menu of a folder (setting `folderTree/fullDepth`) lifts it for good. The Windows folder and hidden system folders stay hidden (`folderTree/hideSystem`).
- **Narrower search areas:** *Quick open* (`Ctrl+O`) and *Search in files* (`Ctrl+Shift+F`) start with the files the filtered folder view shows (while it is filtered), then the folder of the page, then vault or repository, then all favorites — each further press widens.
- **Compact images in PDF:** photos much finer than they appear on the page are reduced to 150 dpi when exporting (`print/pdfImageDpi`); printing on paper is not affected. See [Printing and PDF](docs/manual.md#printing-and-pdf).
- **Images in the right-click menu:** copy path, show in Explorer, open with another program.

### Changed

- **64-bit:** mdVü is now a 64-bit program and needs 64-bit Windows 10 or 11. The installer updates an existing installation in place.
- **Faster start:** a document shows up in about half the time, and the window appears in one go instead of flashing white first. The program file is about a fifth smaller.
- **Print preview, CSS and settings in their own windows** instead of views in the document area. The print preview (`Ctrl+F2`) rebuilds after changes to the document or stylesheet and remembers its zoom by itself; the setting `print/previewZoom` is gone. At zoom levels other than 100 % it is drawn as sharply as the print. The stylesheet (*View → CSS*) is edited in an editor window and applied after a short pause in typing, `Ctrl+S` saves. All document windows share one settings window. `Ctrl+3` now shows document and source side by side, `Ctrl+4` is gone.
- **Zoom per view:** document and source text keep their own zoom; the zoom chip in the status bar belongs to the view you are in.
- **Settings folder moved** from `%APPDATA%\m3Works\mdVu` to `%APPDATA%\m3worksde\mdVu` (license acknowledgement: `HKCU\Software\m3worksde\mdVu`). mdVü moves the folder on the first start and keeps the license acknowledgement; nothing needs to be done. The emoji cache is rebuilt.

### Fixed

- **Remote desktop:** less flicker when drawing over RDP and on terminal servers.

## [1.1.0] — 2026-11-21

### Added

- **German and French user interface:** menus, settings, notices and dialogs are available in German and French. *Language* at the top of the settings page chooses; by default mdVü follows the display language of Windows, and a change takes effect after a restart. German is complete, including the built-in manual (`F1`); French covers mdVü's own texts, the manual stays English for now. See [Settings](docs/manual.md#settings).
- **Seeing what changed:** when another program changes the displayed file, mdVü reloads it and shows the changes in place — new blocks, changed words, removed text struck through — also inside lists, callouts, tables and the frontmatter. A chip in the status bar (`+3 −1 ~2`) counts them and ends the display with a click; removed parts fade after five seconds (setting *Removed text in changes*). See [Seeing what changed](docs/manual.md#seeing-what-changed).
- **Comparing documents:** *Tools → Compare with file...*, with a remembered **comparison reference** (the text as it was at that moment), or with the document of another mdVü window; the same commands are in the right-click menu of a file. After a comparison the reading unit *Changes* (`C`) steps through the changes with the arrow keys, the status bar shows `CHANGE 2/7`.
- **Icons in the pane headers:** a magnifier in the header of the folder view, the outline and the document switches the search strip of that pane on and off — no need to know `Ctrl+F3`. Binoculars above the document open the search in files. An icon is coloured while its strip is open.

### Changed

- **Filter “recently changed”:** the clock in the header of the folder view is now a proper icon; with a filter set it is coloured and shows the period next to it. New periods: 3 days, 1 month, 3 months and 1 year. The filter expands the tree only down to the matching files and keeps folders you opened yourself.
- **Toolbar:** the icon for the user CSS is gone; the view is still under *View*.
- **`settings.ini` is no longer taken over:** versions 1.0.x converted the `settings.ini` of 0.21 and earlier to `settings.yaml` on the first start; 1.1 no longer does, and a `settings.ini` next to the EXE no longer switches on portable mode. Coming from 0.21 or earlier, start 1.0.2 once before updating — or begin with fresh settings.
- **Search syntax:** a semicolon separates alternatives like the comma does (`tag:todo;idea`). In number comparisons a comma is now a decimal comma (`[price:10,5..20]`) — use a semicolon for a list of numbers.

## [1.0.2] — 2026-11-14

### Fixed

- **Printing:** on printers with a non-printable margin the text was shifted against the page (about 3 mm on an HP inkjet), so text near the edge could be cut off. The PDF export was not affected.
- **Title menu bar at 150 % scaling and above:** a light scrollbar appeared next to the window buttons. The spacing of the menu entries now grows with the scaling, like the font.

## [1.0.1] — 2026-10-28

### Added

- **Documentation and samples come with the installer:** unless you untick it, the setup puts this documentation and the sample files into the subfolder `Documentation` of the program folder. The Start menu entry *mdVü Documentation* opens them in mdVü — something to try right away. They are refreshed with every update and removed on uninstall. See [Installation](docs/manual.md#installation-and-first-start).

## [1.0.0] — 2026-10-28

The first release out of beta.

### Added

- **Settings page:** *Help → Settings*, the gear in the toolbar or `Ctrl+,`. Every setting with a short explanation, grouped by topic, rarely needed ones under *Advanced*; changes apply right away, `↺` restores the default. A filter field at the top keeps only the matching settings (name, explanation, key and the choices of a list). With the keyboard, `↓` leads into the list, the arrow keys go from setting to setting, `Enter` or `Tab` into its controls and `Enter`/`Esc` back; the status bar shows where you are (`FILTER`, `SETTING 3/27`, `EDIT`). In the filter, `Esc` clears the text first, then closes the page. See [Settings](docs/manual.md#settings).
- **Installer:** `mdvu-1.0.0-setup.exe` installs for your Windows user only, without admin rights, with a Start menu entry and — if you like — the `.md` file association; uninstalling under *Settings → Apps* removes the association again. The single `mdvu.exe` and the portable ZIP stay available. `mdvu.exe /register` and `/unregister` do the file association from the command line. See [Installation](docs/manual.md#installation-and-first-start).
- **Copy button on code blocks:** move the mouse over a code block and a button in its corner copies the code.
- **TOML frontmatter** (`+++` … `+++`, as in Hugo and Zola) is recognised like YAML frontmatter — shown, collapsed or hidden, and left out of the folder preview.
- **Search hits in the print preview:** `↓` or another `Enter` in the search field lets the arrow keys step through the hits; the status bar shows `HIT 3/12`.
- **Names instead of addresses:** the path bar and the history menu show pages like *Settings*, *Manual* or *Search in files* by name.
- **Tooltips in the colours of the theme**, dark in dark mode.
- **Screen readers:** the buttons of the search strip can be read out (UI Automation).

### Changed

- **Settings are now kept in `settings.yaml` and `state.yaml`** instead of `settings.ini` — with a short description above every value, only values that differ from the default, and edits by hand are kept even while mdVü runs. Changes apply at once, in all windows. An existing `settings.ini` is taken over on the first start and renamed to `settings.ini.bak`. **Keys have new names**, grouped like the settings page: `doc/…` is now `document/…`, `perf/…` is `performance/…`, `ui/theme` and `ui/mode` are `appearance/theme` and `appearance/mode`, `ui/startPage` is `start/page`; the full list is in the [manual](docs/manual.md#settings).
- **All strips are drawn by mdVü itself** — search, search in files, quick open, page setup. No more flicker when the window is resized.
- **Search is a mode:** `Esc` in the document or on a button of a search strip goes back to the search field first; `Esc` in the field closes the strip.
- **The print strip belongs to the preview:** closing it (`×`, `Esc`) closes the preview, and `Esc` in the preview does the same.
- **Window title** shows the file or folder name only — the icon already names the program, and taskbar previews and `Alt+Tab` have little room.
- **The load limit of 50 MB per document** can no longer be changed.
- **No more beta:** the beta section of the license is gone.

### Fixed

- mdVü could end with a series of error messages after the theme or dark mode had been switched several times.
- Pressing `Enter` in a text field of the settings no longer shows “Unknown URL” in the status bar.

## [0.21.0] — 2026-10-20

### Added

- **Quick open (`Ctrl+O`)**, like Obsidian's quick switcher: a strip appears below the path bar; type part of a file name, of an alias (`aliases` in the frontmatter) or of a folder name, and the matches appear in a list below — best first, the folder on the right. `↓` moves into the list, `Enter` opens (from the input field: the first match), `Esc` steps back. Several words must all match; if nothing matches the name, mdVü tries the folder names and finally the letters in order (`mdrd` finds `mdvu-readme`). With the field empty, the list shows the files you opened last. A **folder** (📁) opens right in the list — its subfolders and files, typing searches inside it, `Backspace` goes one level up; with `quickOpen/folder = open` it shows the folder page instead. See [Opening a file](docs/manual.md#opening-files).
- **Press the key again to switch the area:** *Quick open* and *Search in files* start with the place of the current document — its vault, otherwise its repository, otherwise the folder shown in the folder view. If you have favorites, a second `Ctrl+O` or `Ctrl+Shift+F` switches to **all favorites**, the next one back; the button in the strip shows where you are.
- **Search language for Search in files:** `invoice OR reminder`, `invoice -draft`, `(a OR b) c`, `"open items"`, `/regex/`, `#todo`, `file:readme`, `path:2026`, `content:…`, `line:( … )` and `section:( … )` for words in the same line or section, `modified:>=-7d`, `created:2026-10`, `size:>1mb`, frontmatter properties in brackets (`[status:draft]`, `[prio>=2]`, `[client.name:miller]`), and `scope:` to search elsewhere (`scope:#tag`, `scope:repo` …). Without a word you get a plain list of matching files. Mistakes are reported in the status bar. See [Search syntax](docs/manual.md#search-syntax).
- **Emoji cache on disk:** colour emoji are drawn once and kept in a small cache file, so documents full of emoji appear faster from the second start on. Setting: `perf/emojiDiskCacheMB` (default 16, `0` = off). The performance page shows the time spent on emoji.
- **Emoji in PDFs** can now be copied and searched in the PDF viewer (Microsoft Edge still turns them into placeholders when copying — an Edge bug), and fonts from font collections (`.ttc`, such as some CJK fonts) are embedded correctly.
- **Diagnostics page:** the folders listed there open in Explorer with a click (after a confirmation), and the cache folder is listed as well.

### Changed

- **The file dialog moved to `Ctrl+Shift+O`**; `Ctrl+O` is now *Quick open*.
- **Search in files** offers two areas in the strip — the place of the document and all favorites — instead of a list of every vault, repository, folder and tag. Tag areas and the others are reached with `scope:` in the search text; links to earlier result lists keep working.
- `Ctrl`+click in the folder view no longer opens a new window — it is kept free for selecting several entries later. The middle mouse button still does it there, and `Ctrl`+click on a link in a document as well.

### Fixed

- The area button of an open search strip now follows when you choose another folder or open a document in another vault.

## [0.20.0] — 2026-10-17

0.19 was not published; its changes are part of this release.

### Added

- **Tags:** give files and folders your own tags — without changing a single file: mdVü keeps them in `tags.yaml` next to its settings, so a Git repository or someone else's vault stays untouched. Right-click a file or folder (in the folder view, on the path in the status bar or in the open document) and choose **Tags…**. A tag on a folder applies to everything below it. Tags from a document's frontmatter (`tags:`) count as well — one set of tags. A tag line at the top of the document lists them, `#3` in the status bar shows how many there are, *File → Show tags* lists all tags with their places, and *Search in files* searches one tag's places at once or narrows any search with `tag:name`. See [Tags](docs/manual.md#tags).
- **Zoom of the print preview:** while the preview is showing, the zoom item in the status bar belongs to it — *Fit page* (the default), *Fit width* or a fixed percentage; both fit settings follow the window size. Setting: `print/previewZoom`.
- **Several windows:** *File → New window* (`Ctrl+N`), *Open in new window* in the menu of a file or folder, `Ctrl`+click or middle click on a link or in the folder view. Each window keeps its own folder view, history and search; recent files and favorites are shared, and the program ends with the last window.
- **Files go to the running window:** with mdVü already open, a file or folder opened from Explorer or the command line shows up in that window when it belongs to the vault, repository or folder shown there — no second window, and the caches are already warm. Files outside any vault or repository share one window, everything else opens a new window in the same program. Settings: `open/inOpenVault`, `open/inShownFolder`, `open/loose`, `open/other`.
- **Portable mode:** an empty `settings.ini` next to `mdvu.exe` keeps settings, favorites, `user.css` and the license acceptance in the program folder — nothing goes to the user profile or the registry. The license acceptance is tied to the computer and Windows user, so a copied `settings.ini` does not carry it over. Registering as Markdown default is not available in this mode. Releases come with a ready-made `mdvu-<version>-portable.zip`. See [Portable use](docs/manual.md#portable-use).
- **Regular expressions in search:** the `.*` switch of the search strips now works (it had no effect before), and *Find in files* has it as well.

### Changed

- **HTML and XML in code blocks** (`html`, `xml`, `svg` …) are coloured by mdVü's own HTML/XML reader; `<script>` and `<style>` inside HTML are coloured as JavaScript and CSS, SVG inside HTML as XML.
- **Print strip in a narrow window:** the printer list gets narrower first, then *Printer setup…*, *PDF…* and *Print…* move into a menu behind **»**.
- **The window size is no longer shown in the status bar.** It was meant as a help for screenshots; the setting `ui/footerWindowSize` turns it back on.
- **Temporary files in one place:** copied pictures and *Read in browser* now use a single folder `%TEMP%\{mdvu.exe}`; *Help → Diagnostics* shows it.

### Fixed

- **Files saved with a byte order mark (UTF-8 with BOM)** showed their frontmatter as plain text; *Find in files* also missed such frontmatter. Broken since 0.12.
- The links on the start page to the manual and to the list of languages were refused with “Link denied”.
- A `settings.ini` locked by another program (a sync tool, a virus scanner) no longer stops mdVü with an error; mdVü tries again with the next change and when it closes.

## [0.18.0] — 2026-10-12

### Added

- **HTML to Markdown (preview):** *Tools → Convert HTML file to Markdown* turns a local HTML file into a Markdown file next to it and opens it; `mdvu.exe /convert <html> [<md>]` does the same without a window. A file `mdvu-converter.yaml` next to the HTML file controls the details: callouts and code languages by CSS class, parts to skip, links to other converted pages, a frontmatter block, a banner and the base address for relative links. Nothing is downloaded. The converter is a preview — its settings may still change.
- **Show or hide frontmatter:** *View → Show Frontmatter* collapses the YAML header at the top of a file to a single line, so you can still see that there is one; a click on the line shows it again. While you step through search hits, the frontmatter is always shown in full. Print and PDF leave a hidden frontmatter out. Setting: `doc/showFrontmatter`.
- **Messages with a history:** messages in the status bar now come in three kinds — red for what matters (something is missing from the output or has failed), orange for hints, blue for a mere confirmation. A small flag at the right end of the status bar lists the earlier ones.
- **Link target in the status bar:** while the mouse is on a link, or a link is selected with the keyboard, the status bar shows where it leads. Links that leave mdVü (web, e-mail) have their own color.
- **Mark at the reading position:** a thin bar at the left edge shows the line of the caret, the current search hit or the selected link.
- **Diagnostics page:** *Help → Diagnostics* lists the back/forward history with the stored reading positions, and the folders mdVü uses.
- **Window size is remembered** — separately for each screen size, so the notebook display and the large monitor each keep their own. The position is left to Windows. Setting: `ui/windowSize`.

### Changed

- **A running search moves along:** when you open another document while the search strip is open, the term is searched there right away and the hits are highlighted. `Enter` and `F3` search again instead of doing nothing when there are no hits yet.
- **Links within a document are part of the history:** a jump to `[section](#section)` can be undone with *Back*.
- **Link navigation keeps the page where it is:** a page opened with the links unit no longer jumps to its first link if that link is off screen (`LINK 0/41`); `↑` on the topmost link returns to the top of the page.
- **Messages that matter are red and stay longer:** “Preview limited to 200 pages” and “Table wider than page” were easy to miss. Reaching the start or end of the history is now only a brief blue note.

### Fixed

- In print, the title of a callout could stay alone at the bottom of a page.
- The caret now takes the text color of the document instead of a fixed color.
- Where a word broke across two lines at a hyphen (a link such as “Little Snow-white”), part of it was left out of the selection, the search highlight or the link mark.

## [0.17.0] — 2026-10-10

### Added

- **Pictures in tables:** a table cell that contains only pictures now shows them instead of their alt text. A picture without a width of its own is limited to 400 px; the setting `doc/tableImageMaxWidth` changes that (0 = natural size). A cell that mixes pictures and text still shows the alt text.
- **Performance page:** *Help → Performance* shows what mdVü measured in the current session — how long the last pages took to load and to appear, what the caches hold and how much memory is in use. *Detail level* at the top of the page (normal, medium, verbose) adds a breakdown of each page into its steps; steps that take a quarter of the time or more are highlighted.
- **Cache settings:** the text cache (`perf/textCacheMinMB`, `perf/textCacheMaxMB`, `perf/textCacheIdleMinutes`) and the image cache (`perf/imageCacheMB`, `perf/imageWicDecoder`) can be adjusted; the defaults are 8/16 MB for text and 64 MB for images.
- **Links to pictures and PDFs:** a link such as `[[photo.jpg]]` or `[scan](contract.pdf)` now opens the file in its default application, after a confirmation. Such files do not become part of the back/forward history.

### Changed

- **Faster paging through documents:** words and emoji that have been laid out once are kept instead of being worked out again on every page; colour emoji stay for the whole session. Going back to a page you have already seen is noticeably quicker.
- **Faster pictures, less memory:** PNG and JPEG files are decoded by Windows at the size they are shown, when they are first drawn, and kept in a cache of that size.
- **Faster folder page:** the page of a folder with a few hundred files appears in well under a tenth of a second (measured: 280 files in about 70 ms instead of 170 ms).
- **Faster outline:** replacing the outline when a page changes takes a fraction of the time it did.

### Fixed

- Clicking a link to a picture showed the file as unreadable text in the document view.

## [0.16.0] — 2026-10-09

### Added

- **Explorer context menu:** *File → Register as Markdown default* now also adds *Print with mdVü* (opens the print preview), *Export as PDF with mdVü* and *Open with mdVü* to every `.md` file — even when another program such as Obsidian is the default — and *Open in mdVü* to folders; inside a vault or repository the whole of it opens. On Windows 11 these are under *Show more options*. Already registered? Register once more. See [Opening files](docs/manual.md#opening-files).
- **Screen readers, first steps:** the folder view and the outline now work with screen readers (tested with Narrator) — they announce the selected file or heading, and whether a folder is expanded. The document view itself cannot be read by screen readers yet; until it can, **Read in browser** (`Ctrl+Shift+B`, *View* menu) opens the current document as a web page in your default browser, where every screen reader handles headings, lists, tables and links. Making mdVü fully accessible is a declared goal — feedback from screen reader users is very welcome. See [Screen readers](docs/manual.md#screen-readers).

### Changed

- **Start page with favorites:** the start page (*File → Start page*) now lists your favorites next to the recently opened files. As soon as you have opened a file once, mdVü starts with the start page instead of the welcome page; the welcome page is still available under *Help → Welcome page*. The start page gets the keyboard focus with link navigation switched on, so the arrow keys and `Enter` work right away. Which page mdVü starts with can be set in `settings.ini` (`ui/startPage`) — see [Settings](docs/manual.md#settings).
- **The whole vault or repository in the folder view:** opening a file or folder that belongs to an Obsidian vault or a Git repository — from the command line, the file dialog, drag & drop, a link or the recent files — now shows the whole vault or repository in the folder view, with the file or folder selected, instead of just its own folder. Moving around inside it no longer changes the folder view. Clicking a folder in the path bar or dropping a folder onto the window also shows its folder page. See [Opening files](docs/manual.md#opening-files).
- **Faster folder view in large vaults:** switching to a large vault or repository is noticeably quicker — each folder is now read only once, and folders whose name starts with a dot (`.git`, `.obsidian`, `.trash` …) are neither shown nor searched. The setting `ui/folderTreeHideDot = false` shows them again.
- **Staying in the link unit:** following a link while the unit *Links* is active keeps it — the next document starts at its first link on screen, so you can read on from link to link without the mouse. Links that carry a search (the hits of *Search in files*) still open with their search.

### Fixed

- The scrollbars of the folder view and the outline could flicker every half second, and mdVü caused a small but constant load in Task Manager even while idle. Both are gone — and screen readers no longer repeat the name of the folder view over and over.
- The folder page did not show the **Obs**/**Git** badge of the vault or repository it belongs to, and *Search in files* did not offer the vault as scope from there. The result page of a search now shows the badge of its folder as well.
- Wikilinks inside table cells were shown as plain text and could not be clicked. They now work like everywhere else, including the alias form `[[Note\|text]]` that Obsidian uses in tables. `%%comments%%` in table cells are hidden as well.

## [0.15.0] — 2026-10-08

### Added

- **Folder page:** selecting a folder in the folder view shows it as a page — its subfolders and Markdown files with size, date and the first lines of each file. `Enter` moves into the page with link navigation: the arrow keys go from file to file, `Enter` opens one. The page follows changes in the folder. See [Folder view and search](docs/manual.md#folder-view-and-search).
- **Recently changed at a glance:** a coloured dot behind each file in the folder view shows how long ago it was changed — red within 10 minutes, orange within an hour, yellow within a day, grey within a week. Folders show the dot of their most recently changed file, even when collapsed. The dots follow changes made by other programs while mdVü is open, and a file that has just been changed or added lights up briefly. See [Folder view and search](docs/manual.md#folder-view-and-search).
- **Filter by last change:** the clock ⏱ in the header of the folder view shows only files changed in the last 10 minutes, 30 minutes, hour, day or week. The filter combines with the search in the folder view and stays on when you open another folder.
- **Mouse back/forward buttons:** the side buttons of the mouse (and the browser keys of some keyboards) go back and forward, like in a browser. On keyboards with `AltGr`, `AltGr+←`/`→` does the same as `Alt+←`/`→` — with one hand next to the arrow keys.

### Changed

- **Peek while browsing:** clicking or moving with the arrow keys through the folder view or the outline still shows each document right away, but only as a *peek* — it no longer fills the history (*Back*) or the list of recent files, and the path bar shows its name in italics. `Enter` or a double-click opens it for real and moves the focus into the document; so does clicking into the document or `F6`. Jumps in the outline made with `Enter` or a double-click are now part of the history. `Ctrl+Shift+E` goes to the folder view. See [Folder view and search](docs/manual.md#folder-view-and-search).
- **Short notices instead of dialogs:** going back or forward past the end of the history no longer opens a message box — the status bar says *Start of history reached* or *End of history reached* for a moment, in red. Other short messages (path copied, preview limited, …) appear there as well.
- **Folder view depth:** inside an Obsidian vault or a Git repository the folder view now shows all subfolders instead of two levels. Elsewhere the limit of two levels stays, so that opening a drive root doesn't scan the whole drive. If large vaults or repositories feel slower because of this, please [let us know](https://github.com/m3repo/mdvu/issues) — the depth could then become a setting.

### Fixed

- When the window is made wider, narrow strips of document content no longer flash up between the folder view and the document.

## [0.14.0] — 2026-10-07

### Added

- **Copy with formatting:** `Ctrl+C` in the document now puts the selection on the clipboard as text *and* as HTML, the way a browser does. Pasted into Word, Outlook or OneNote, headings, bold and italics, lists, tables and links arrive as such — with the fonts and colours of the print layout. A heading or list you only partly selected keeps its format. Images go along as links to the original files in their original format (Word embeds them when pasting); relative links and Obsidian embeds are resolved to absolute paths. Callout backgrounds don't arrive in Word yet.
- **Copy as Markdown:** `Ctrl+Shift+C` copies the Markdown source of the selection — starting at a heading or list item, including its `##` or `-`.
- **Context menu in the document:** a right click (or the context-menu key) offers Copy, Copy as Markdown, Back and Forward.
- **Line breaks with `<br>`:** `<br>`, `<br/>` and `<br />` start a new line — inside table cells, too, where Markdown has no other way. See [Inline HTML](docs/markdown-support.md#inline-html).
- **Zoom menu and persistent zoom:** a click on the zoom value in the footer offers all steps from 50 to 200 %. The zoom is kept for the next start (`doc/zoom` in `settings.ini`).
- **Unit menu:** a click on `SCROLL`/`CARET`/`LINK`/`HIT` in the footer opens a menu with all reading units.

### Changed

- In *Search in files*, the scope list is narrower; when opened it is as wide as the longest entry.

### Fixed

- In caret mode, the hover highlight in the footer no longer flickers between the element under the mouse and another one.
- In narrow windows, the buttons of the search strips no longer slide to the left into the folder view.

## [0.13.0] — 2026-10-06

### Added

- **Charts from Mermaid code blocks:** pie charts (`pie`), bar/line charts (`xychart-beta`, also horizontal) and sequence diagrams (`sequenceDiagram` with activations, notes, frames, numbering and participant symbols) are drawn by mdVü itself — a deliberately slimmed-down subset of Mermaid, without JavaScript. The charts follow dark mode and `user.css` and stay vector graphics in print and PDF. Other diagram types remain code blocks; a faulty chart shows its code block with a note naming the line. See [Charts](docs/markdown-support.md#charts-mermaid-subset).
- **Flowcharts from Mermaid code blocks:** `flowchart`/`graph` in all four directions, with the common node shapes, dotted and thick edges, circle and cross ends, edge labels and loops. mdVü arranges the nodes in levels like Mermaid's default renderer, so nodes and labels never overlap and edges cross as rarely as possible. `subgraph` frames and styling statements are skipped for now. See [Flowcharts](docs/markdown-support.md#flowcharts).
- **Reading with the keyboard:** the arrow keys move in a unit you choose, shown in the footer — `0` scroll (as in a browser), `1` caret (`F7` switches between the two), `L` links, `H` search hits. In the link unit `←`/`→` go through the links in reading order, `↑`/`↓` to the nearest link in the line above or below, and `Enter` follows it; `Tab`/`Shift+Tab` always go to the next/previous link. It starts at the first link on screen and works in very large documents too, also in parts not displayed yet. The unit belongs to the place: Back brings it back, including the active link. See [Reading with the keyboard](docs/manual.md#reading-with-the-keyboard).
- **Favorites:** `Ctrl+D` keeps the current folder as a favorite (the star in the toolbar shows it), `Ctrl+Shift+D` opens the list — arrow keys and `Enter` open one, `Del` removes it. Favorites are also in the *File* menu and in the menu of a file or folder, and *Search in files* can search all favorites at once, grouped by favorite. See [Favorites](docs/manual.md#favorites).
- **The file's own menu:** clicking the file path in the status bar opens a menu for that file — copy the path, show it in Explorer, open it in Obsidian (inside a vault) or with another program. A right-click on a file or folder in the folder view, or on the Obs/Git badges, opens the same menu.
- **Menu bar by keyboard:** `F10` or a single `Alt` puts the menu bar into keyboard mode — `←`/`→` choose a menu, `Enter` opens it, `↑`/`↓` and `Enter` run an entry, a letter jumps to it, `Esc` steps back. `Alt`+initial letter opens a menu directly.

### Changed

- **From the search into the document:** in the document search, the first `Enter` searches and every further `Enter` — and `↓` at any time — moves into the document with the unit *hits*, so `←`/`→` walk on through them. In *Search in files*, `Enter` on the result list that is already showing, and `↓` at any time, move into the list with the unit *links*; if the term or options have changed, `↓` searches first. `Esc` steps back one at a time: from the links or hits into the search field, from there out of the strip into the document, scrolling.

### Fixed

- `Enter` and `Esc` in the search fields no longer sound the Windows beep.

## [0.12.1] — 2026-10-03

### Added

- **Links to missing notes or files are shown paler**, like Obsidian's unresolved links — wikilinks and relative Markdown links alike. They stay clickable. Inside a vault the marking follows along when you add or delete a note. The colour can be changed via `a.unresolved` in `user.css`.

## [0.12.0] — 2026-10-03

### Added

- **Search in files:** `Ctrl+Shift+F` searches all Markdown files of the current Obsidian vault, Git repository or folder. The result is a document of its own: files whose name matches first, then the hits grouped by folder with up to three lines of context. A click on a line number opens the file at exactly that hit, with the document search filled in so `F3` walks on. Back returns to the list at the place you left; `F5` searches again. Large folders are searched in the background. Options: match case, beginning of words (`der` finds *derzeit* and *Nord-der*, not *oder*) and whole words. See [Search in files](docs/manual.md#search-in-files).
- **Highlights and inline HTML:** `==text==` highlights like a text marker, as in Obsidian — in print and PDF too. A short list of HTML formatting tags is understood: `<u>`, `<mark>`, `<s>`, `<b>`, `<i>`, `<kbd>` (key caps) and `<span class="…">` for your own styles; every other tag stays literal text. See [Highlights](docs/markdown-support.md#highlights) and [Inline HTML](docs/markdown-support.md#inline-html).
- **Links jump to a section in another document:** `[[Note#Heading]]` and `[details](note.md#installation)` open the document and scroll to the heading. The target may be the anchor name or the heading's text; `[[Note#Chapter 2#Details]]` picks "Details" under "Chapter 2" when the title occurs twice. A link to the document that is already open just jumps. The outline takes the same route: after Back, Forward returns to the heading you last picked there. In large files mdVü jumps as soon as the heading has been loaded; if it is missing, the document opens at the top with a notice in the status bar.
- **Linking to places:** a link `mdvu:open?uri=…&find=term` opens the document, highlights every match like the search does and shows the search strip (`&case`, `&word`, `&hit=3` as in the search). `&mark=12-14` or `&mark=12:5-20` highlight lines or ranges of the source text, as often as you like and in colour if you wish (`~warn`, `~ffcc00`); the colour classes can be changed in `user.css`. `Esc` clears them. See [Linking to places](docs/markdown-support.md#linking-to-places).
- **Back takes you to where you were:** back/forward restores the reading position instead of landing at the top of the document — anchored to the line of text, not to pixels, so it still fits after a change of window width, zoom or piecewise loading. A running search comes back too: term, options, active hit and the search strip.
- **Search in the outline:** `Ctrl+F3` with the focus in the outline filters it to matching headings (with their parents) and highlights the search text — just like the folder view. When you close the search, it is expanded the way it was before.

### Changed

- **The document search covers the whole text**, including parts of large files that haven't been displayed yet. Until now it only found what had already been built — hits further down only showed up once you had scrolled there.
- **Search as you type:** mdVü searches after a short pause (0.3 seconds) and from 3 characters on, so typing stays smooth in large documents too. `Enter` and `F3` search right away, shorter terms as well; a term in quotes (`"ab"`) searches for exactly that text.
- **`F3` / `Shift+F3` always act on the main pane**, even with the focus in the folder view or the outline. Only `Ctrl+F3` depends on where you are.

### Fixed

- Markdown links to another document with an anchor (`other.md#section`) led nowhere.
- Percent-encoded links, as Obsidian writes them (`My%20Note.md`), were not found.
- In very large documents, anchors and the outline could not reach headings that hadn't been loaded yet, and duplicate headings far apart could share the same anchor.
- Crash in very large documents when searching with `F3` or selecting text after scrolling far.
- Crash when dragging with the mouse button held down after clicking a link that jumps far.
- After closing the search in the folder view, the tree was collapsed down to the selected file; it now looks the way it did before the search.

## [0.11.0] — 2026-10-02

### Added

- **Callouts look like in Obsidian:** a coloured box with a title line in the type's colour, in light and dark mode. Without a title, the type name stands in (`> [!warning]` → "Warning"). The colours are Obsidian's defaults; aliases such as `caution` or `tldr` share their group's colour, and unknown types are drawn like `note`. Your `user.css` can restyle every type and its title line (`callout-title`) — see [Colouring callouts](docs/css-customizing.md#colouring-callouts).

### Fixed

- The title of a callout (`> [!note] My title`) was dropped.
- Strikethrough and the underline of links were missing from PDF exports.

## [0.10.1] — 2026-09-30

### Fixed

- **Obsidian comments** (`%%…%%`, inline and as blocks) were shown — and printed. They are now hidden everywhere, including print and PDF.

## [0.10.0] — 2026-09-30

### Added

- **Wikilinks and embeds work like in Obsidian:** inside a vault, `[[Note]]` and `![[picture.png]]` are resolved by name anywhere in the vault — no path, no `.md` needed; with duplicate names the same folder wins, then the one closest to the vault root. mdVü reads the vault's file names in the background and keeps them up to date, so a note or picture added in Obsidian is found right away. `[[#Heading]]` jumps within the document. Outside a vault, `[[Note]]` finds `Note.md` next to the current file.
- **Obsidian vaults and Git repositories are recognised:** the status bar shows **Obs**, **Git** or **Obs/Git** with the folder name; a click opens the vault or repository in the folder view.
- Inside an Obsidian vault, line breaks follow the vault's *Strict line breaks* setting, so notes look as they do in Obsidian. Outside a vault, the new setting `doc/lineBreaks = newline` breaks at every line.

### Fixed

- `[[Note]]` without `.md` used to lead nowhere.
- Line breaks marked by two trailing spaces or a backslash (`\`) were shown as a space; they now break the line, as the Markdown standard requires.

## [0.9.0] — 2026-09-24

### Added

- **Page setup** in the print preview: a strip at the top selects printer, paper size (A3, A4, A5, A6, Letter, Legal) and portrait/landscape. The preview re-paginates immediately, and print and PDF use exactly the format shown. *Printer setup…* opens the Windows printer settings without printing. `Ctrl+Shift+P` shows or hides the strip; the choice is remembered (`print/paper`, `print/orientation`, `print/printer`).

### Changed

- Printing goes through the page setup: the print dialog starts with the chosen printer and paper, and changes made there flow back into the preview — so printer driver and preview always agree on the format.
- The search strip now uses native Windows controls: it follows dark mode and scales cleanly with the display DPI.

### Fixed

- Printouts sit exactly on the paper: the printer's non-printable margin is now taken into account instead of shifting the page by that amount.

## [0.8.0] — 2026-09-16

The first public beta, and the first release under the name **mdVü**. Until version 0.6 the program was called *mdView* and lived inside the m3 library repository; it now has a repository, a version scheme and a release process of its own.

### Added

- **Outline pane** — all headings of the open document as a tree below the folder view; clicking jumps to the spot and flashes the target.
- **Path bar** above the document, with clickable path segments.
- **History** like a browser: back and forward via toolbar icons or `Alt+←` / `Alt+→`, right-click on the arrows opens the history list.
- **Search in every pane**: `Ctrl+F` opens the search strip for the view you are reading, `F3` and `Shift+F3` step through the hits, and `Ctrl+F3` searches wherever the keyboard focus is — the only way to reach the folder view, whose tree is filtered down while you type. `Esc` closes the strip; the search term survives it, so `F3` picks the search up again.
- **Start page** listing the last five documents.
- **PDF export** with a bookmark tree built from the document headings.
- **Crash report**: on an access violation, mdVü writes `mdvu.crash.log` next to the executable. Nothing is sent anywhere — the file is yours to mail in or ignore.
- **Import baseline check** in the release process: the DLL imports of the EXE are compared against a versioned baseline before signing, so that a networking library sneaking in would be caught. mdVü imports no socket DLL at all.
- **Signed releases**: published builds are code-signed and timestamped.

### Changed

- **Renamed to mdVü.** Along with it: the settings folder (`%APPDATA%\m3Works\mdVu`), the file-type identifier for the `.md` association, and the internal URL scheme.
- The document lifecycle moved into the rendering library, which makes loading large files noticeably smoother (the beginning of the document appears immediately, the rest streams in).
- Dark mode is now entirely CSS-driven, so your own `user.css` rules survive a mode switch.
- Wide tables in print and PDF are now *fitted* rather than squeezed: the font shrinks up to 30 %, long-text columns are capped, the rest is cut off at the right margin. The old behaviour is available via `print/tableFit = squeeze`.

### Notes for testers coming from mdView 0.6

The rename is a clean break, on purpose:

- Settings from `%APPDATA%\m3Works\MarkdownView` are **not** migrated — folder, MRU list and your `user.css` need to be set up again.
- An existing `.md` file association still points at the old program. Re-register via *File → Register as Markdown default*.
- The license has to be accepted once more.

## Earlier history

Versions up to 0.6 were released as *mdView* and are not documented here. They brought the core of what mdVü is today: the Markdown renderer with its own layout engine, print and print preview, the folder view, the CSS editor, dark mode, drag & drop, the `.md` file association and the license mechanism.
