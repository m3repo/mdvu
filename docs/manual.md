# mdVü — Manual

Markdown viewer for Windows · © 2026 Martin Niedergesäß · *[Deutsche Version](manual.de.md)*

---

This is the extended manual for readers who want the whole picture, including installation, settings and troubleshooting. A shorter version ships inside the program — press `F1`.

**Contents**

- [Why a Markdown viewer?](#why-a-markdown-viewer)
- [Installation and first start](#installation-and-first-start)
- [Portable use](#portable-use)
- [The window at a glance](#the-window-at-a-glance)
- [Opening files](#opening-files)
- [PDF files](#pdf-files)
- [Seeing what changed](#seeing-what-changed)
- [Folder view and search](#folder-view-and-search)
- [Outline](#outline)
- [Reading with the keyboard](#reading-with-the-keyboard)
- [Favorites](#favorites)
- [Tags](#tags)
- [Path bar, back and forward](#path-bar-back-and-forward)
- [Views and windows](#views-and-windows)
- [Printing and PDF](#printing-and-pdf)
- [Converting an HTML file to Markdown](#converting-an-html-file-to-markdown)
- [Dark mode](#dark-mode)
- [Frontmatter](#frontmatter)
- [Screen readers](#screen-readers)
- [Customizing the display](#customizing-the-display)
- [Settings](#settings)
- [Limits](#limits)
- [Keyboard shortcuts](#keyboard-shortcuts)
- [Command line](#command-line)
- [Troubleshooting](#troubleshooting)
- [Uninstalling](#uninstalling)

## Why a Markdown viewer?

There are excellent Markdown *editors* — Obsidian, Typora, VS Code and many more. So why a viewer?

Because reading is not writing. If you just want to look up a note, skim a document or simply *view* an `.md` file someone sent you, you don't need an editor with plugins, vaults and sync — you need a program that starts instantly, shows the file and gets out of your way.

That's exactly what mdVü is built for:

- **Lean:** a single EXE under 15 MB, no frameworks or runtimes to install.
- **Fast:** a native Windows application with its own rendering engine. Even large documents open without noticeable delay.
- **Light on memory:** uses a fraction of the RAM of Chromium-based editors, which ship a complete browser with every window.
- **A companion, not a replacement:** mdVü doesn't try to displace Obsidian & co. It's the tool for the quick look — double-click a file in Explorer, read, done. Your editor stays in charge of writing.

## Installation and first start

Every release on the [Releases page](https://github.com/m3repo/mdvu/releases/latest) comes in three forms, all code-signed:

- **`mdvu-<version>-setup.exe`** — the installer. It installs for your Windows user only, without admin rights, into `%LOCALAPPDATA%\Programs\mdVu`, and adds a Start menu entry and an entry under *Settings → Apps*. On request it registers mdVü for `.md` files („Open with" and the Explorer context menu). Unless you untick it, it also installs this documentation and the sample files into the subfolder `Documentation` — the Start menu entry *mdVü Documentation* opens them in mdVü, so there is something to try right away. A newer setup simply installs over the existing version.
- **`mdvu.exe`** — the program on its own, no installation needed. Put it wherever you like — a program folder, a synced folder — and start it.
- **`mdvu-<version>-portable.zip`** — for a USB stick or a tools folder that travels with you, see [Portable use](#portable-use).

On the very first start the license is shown and has to be accepted once. Without the installer, *File → Register as Markdown default* makes `.md` files open in mdVü on double-click; Windows may ask you to confirm the choice once via „Open with".

No admin rights are required, and no services or scheduled tasks are created. Apart from its program folder, mdVü writes to exactly two places — see [Uninstalling](#uninstalling). If you want it to write to none, use the [portable mode](#portable-use).

**If SmartScreen warns you:** published builds are code-signed and timestamped, but Windows also considers *reputation*, which a new build has yet to earn. „More info → Run anyway" starts the program; you can verify the signature beforehand via *Properties → Digital Signatures*.

## Portable use

mdVü can also run without leaving anything in your user profile or the registry — from a USB stick, a synced folder or a tools folder you carry from computer to computer. The portable download (`mdvu-<version>-portable.zip`) contains `mdvu.exe` and an empty `settings.yaml`; unpack both into the same folder.

**How it works:** if a file named `settings.yaml` lies next to `mdvu.exe`, mdVü runs in portable mode and keeps everything in that folder — `settings.yaml` (settings), `state.yaml` (recent files, window size, license acceptance), `user.css`, `favorites.yaml`, `tags.yaml` and the `notes` folder. Any existing `.exe` becomes portable the same way: just create an empty `settings.yaml` next to it. Delete the file (or move the EXE away from it) and mdVü uses the normal settings folder again; the two never mix. Settings are not carried over between the modes — copy `user.css`, `favorites.yaml`, `tags.yaml` and the `notes` folder by hand if you want them in both.

**The folder must be writable.** If it is not (for example below *Program Files*, or a write-protected stick), mdVü says so at startup and runs anyway, but cannot save anything — not even the license acceptance, so you would be asked again on every start.

**License acceptance:** in portable mode it is stored in `state.yaml`, tied to the computer and the Windows user. On a computer or user account where you have not accepted it yet, the license is shown once — a `state.yaml` copied from someone else does not count. Each computer you use keeps its own entry.

**What is not available:** *File → Register as Markdown default* — the association would point to a folder that may move or carry another drive letter next time. *File → Remove Markdown registration* still works, for cleaning up after an earlier installed copy.

*Help → Diagnostics* shows the settings folder as *Settings (portable)*.

## The window at a glance

![mdVü main window |620](img/mdvu-screenshot-main-en.png)

The window has no classic menu bar — the **main menu sits in the title bar** (*File*, *View*, *Tools*, *Help*), next to the toolbar icons.

Below that, the window is split:

- **left, top:** the **folder view** — the current folder as a tree, Markdown and PDF files only
- **left, bottom:** the **outline** of the open document — all headings as a tree
- **right, top:** the **path bar** with the location of the current file
- **right, centre:** the **document**
- **far right:** your [notes](#notes), when shown
- **bottom:** the status bar with document information and notices, and where the file lives (Obsidian vault, Git repository)

The header of each pane carries small icons on the right: a **magnifier** searches in that pane, the **clock** in the folder view filters it by recently changed files, and the **binoculars** above the document open the [search in files](#search-in-files). An icon is coloured while its strip is open or its filter is set.

`F6` cycles the keyboard focus between the panes.

## Opening files

There are several ways to open a file:

- **Drag & drop:** drop an `.md` or `.pdf` file or a whole **folder** onto the window. A folder opens in the folder view and shows its folder page. If you drop several things at once, a file takes precedence over a folder.
- **Quick open** with `Ctrl+O`: a strip appears below the path bar, as with the search. Type part of a file name, of an alias (`aliases` in the frontmatter, as in Obsidian) or of a folder name — the matches appear in a list below, best first; folders are marked with 📁, the folder of each match is shown on the right. Choosing a folder **steps into it** right in the list: a header line shows where you are, below come its subfolders and files; typing now searches only inside this folder (also further down), `Backspace` in the empty field goes one level up. With the setting `open/quickOpenFolder` = `open`, a folder opens as folder page instead, ready for the keyboard (arrow keys from link to link). Folders count if they contain Markdown files (also further down). `↓` moves into the list, `↑`/`↓` choose, `Enter` opens (from the input field: the first match); `Esc` in the list returns to the input field, a second `Esc` closes. Several words must all match, in any order; if nothing matches the name, mdVü also tries the folder names and, as a last resort, the letters in order (`mdrd` finds `mdvu-readme`). It starts with the **folder of the current document** and its subfolders — or, while the folder view is **filtered** (its search, the clock, `Ctrl+Q`), with just what the filtered folder view shows. Press `Ctrl+O` once more (or click the button on the right of the strip) to widen the area step by step: the folder of the document, its whole **vault** or **repository** (otherwise the folder of the folder view), **all favorites** — and from the last one back to the first. The areas are the same as in [search in files](#search-in-files). With the field empty, the list shows the files you opened last.
- **Open dialog** with `Ctrl+Shift+O`.
- **Start page** (*File → Start page*): the files you opened last and your favorites, one click away. As soon as you have opened a file once, mdVü starts with this page; the welcome page of the first start is in the *Help* menu.
- **Folder view:** clicking a file in the folder tree on the left, or moving through the tree with the arrow keys, shows it right away — just a **peek**: it does not end up in the history (*Back*) or among the recent files, and the path bar shows its name in *italics*. `Enter` or a double-click opens the file for real and moves the focus into the document; clicking into the document or `F6` does the same for a peeked file. `Ctrl+Shift+E` takes you back to the folder view. A **folder** shows up as a page of its own: its subfolders and Markdown files with size, date and the first lines of each file. `Enter` (or clicking into the page) moves into it ready for the keyboard — the arrow keys go from link to link, `Enter` opens a file or subfolder. Opening a file or folder that belongs to an Obsidian vault or a Git repository — from the command line, the file dialog, drag & drop, a link, the path bar or the recent files — shows the **whole vault or repository** in the folder view, with the file or folder selected; if they are nested, the innermost one. As long as you stay inside it, the folder view stays put. Files and folders whose name starts with a dot (`.git`, `.obsidian` …) are not shown (setting `folderTree/hideDot`), nor are the Windows folder and hidden system folders such as `$Recycle.Bin` (`folderTree/hideSystem`).
- **Recently used:** the *File* menu lists recently opened files and folders. The **start page** (*File → Start page*) also shows the last five files.
- **Double-click in Explorer:** *File → Register as Markdown default* associates mdVü with `.md` files (per user, no admin rights required). Windows may ask once via "Open with" — see [Troubleshooting](#troubleshooting).
- **Explorer context menu:** the same registration adds *Open with mdVü*, *Print with mdVü* (opens the print preview) and *Export as PDF with mdVü* to every `.md` file — even if another program is the default — and *Open in mdVü* to folders. On Windows 11 they are under *Show more options* (`Shift+F10`). If you registered with an earlier version, register once more to get them.
- **Command line:** `mdvu.exe "C:\Notes\Readme.md"` — see [Command line](#command-line).
- **Several windows:** *File → New window* (`Ctrl+N`) opens the current document in a second window; *Open in new window* in the menu of a file or folder (right-click in the folder view or on the path in the status bar) does the same for that file or folder, and so does `Ctrl`+click on a link or the middle mouse button on a link or in the folder view. Each window has its own folder view, history and search; recent files and favorites are shared. The program ends with the last window.
- **mdVü already running:** a file opened from Explorer or the command line stays in the running program. If it lies in a vault or repository open in one of the windows, or in the folder shown in a folder view, it opens there and the window comes to the front. A file outside any vault or repository goes to the window that already shows such a file, so stray files don't pile up windows. Anything else opens a new window. *Print with* and *Export as PDF with* always run on their own. If a dialog is open in mdVü, the file opens in a separate mdVü instead.

If the displayed file is changed by another program, mdVü reloads it automatically and shows what changed — see [Seeing what changed](#seeing-what-changed); the scroll position is preserved. `F5` reloads manually and shows the plain document. Files that appear in or disappear from the current folder show up in the tree without a manual refresh; this works recursively, for subfolders too.

Very large files are loaded up to a limit of **50 MB** — a banner at the top of the document indicates that only the beginning is shown. See [Limits](#limits).

## PDF files

mdVü shows PDF files in a view of its own, right in the window — no need to switch to another program. A PDF opens like any other file: from the folder view, with quick open (`Ctrl+O`), the open dialog, drag & drop, the command line or a link in a document, also a Wikilink such as `[[report.pdf]]` in a vault. A link can name a page: `[manual](manual.pdf#page=12)`. Opening a PDF from a document needs no confirmation, because no other program is started.

- **Reading:** the pages are shown one below the other. Scroll with the mouse wheel, the arrow keys, `Page Up`/`Page Down`, `Space`/`Shift+Space`, `Home` and `End`. The status bar shows the current page as `3 / 40`.
- **Zoom:** `Ctrl+Plus`/`Ctrl+Minus`/`Ctrl+0` or `Ctrl`+mouse wheel; the zoom chip in the status bar also offers *Page width* and *Whole page*.
- **Back and forward** return to the page and position you left, as in a document.
- **Encrypted PDFs** ask for the password. It is only kept in memory while the file is open, never saved.
- **Printing:** `Ctrl+P` passes the PDF to its default application for printing. *Export as PDF* is not available while a PDF is shown.
- **Changes on disk:** if the PDF is changed by another program, mdVü reloads it and stays on the same page.
- **Folder view:** PDF files are listed next to the Markdown files; the setting `folderTree/showPdf` (*Settings → Folder tree → Show PDF files*) hides them.
- **Searching:** `Ctrl+F` searches the text of the PDF, `F3` goes to the next hit. Conditions from the search syntax work here too, e.g. `invoice pages:1-3`.
- **Images:** black-and-white scans in the JBIG2 format are shown too. If a page contains an image mdVü cannot show completely, a yellow strip at the top says so.
- **Selecting and copying:** select text with the mouse and copy it with `Ctrl+C`, as in other PDF programs.
- **Search in files** also searches the text of PDFs, see *Search in files*.

## Seeing what changed

When the open file is changed by another program, mdVü does not just show the new version — it shows **what changed**, right in the document:

- **new blocks** (paragraphs, list items, table rows …) with a green background,
- **removed blocks** in red at the place where they used to be — built as they looked before, so a removed list item still has its number and a removed table row its columns,
- **removed words** inside a block struck through in red, right before what replaced them,
- **changed words** inside a block highlighted in green — also words whose formatting changed (`word` → `**word**`) and link texts whose target changed,
- an image with a new source as a whole in yellow,
- the frontmatter line by line; when it is collapsed, its line turns yellow and says how many lines changed: `--- frontmatter (5 lines, 2 changed) ---`.

After an automatic reload the red parts — removed blocks and words — disappear after **5 seconds**, so only what is new stays green; the setting `document/showRemoved` keeps them (`show`) or never shows them (`hide`). After a comparison you started yourself they stay. Further changes add up: you always see everything that changed since the first reload, until you end the display. The status bar shows a chip such as `+2 −1 ~3` (inserted, removed, changed blocks); a **click on the chip** hides the changes, and so does **`F5`**, which reloads the document without them. `Esc` deliberately leaves them alone. Opening another document ends the display as well. If you don't want this at all, switch it off with the setting `document/showChanges`; mdVü then simply reloads.

**Walking through the changes:** press `C` in the document for the unit *Changes* (`CHANGE 2/5` in the status bar): `←`/`→` (and `↑`/`↓`) go from change to change in reading order, removed blocks included; the bar at the left edge marks the current one. See [Reading with the keyboard](#reading-with-the-keyboard).

**Comparing on purpose:** the open document always counts as the newer version — mdVü shows what the other one lacks or has differently:

- *Tools → Compare with file...* picks the older version in a file dialog; *Compare with current document* in the menu of a file (right-click in the folder view) does the same for that file.
- *Tools → Set as comparison reference* remembers the text of the open document **as it is now**. Later — after editing it in another program, or with a different document open — *Tools → Compare with reference* shows what changed since then. The reference lasts until mdVü is closed and works in every window. Both commands are also in the menu of the file name in the status bar.
- *Tools → Compare with window: …* compares with the document shown in another mdVü window (with only one window the entry is greyed out).

After such a comparison mdVü switches to the unit *Changes* and selects the first change. A reload by itself keeps your reading position instead.

**Side by side:** *View → Compare side by side* (while changes are shown) puts the earlier version on the left — removed blocks in red, changed words highlighted in red — and the document on the right with only the new and changed parts. Both sides scroll together (*View → Couple document and source*). The unit *Changes* (`C`) works on both sides: on the right a removed block is a stop at the place where it was, and the left side selects it; on the left an added block is a stop at the place where it would be, and the right side selects it. `F6` also reaches the left side. Each side has its own search (`Ctrl+F` where the focus is) and a context menu to copy. The same command, `Ctrl+1` or the changes chip return to the normal view. With the setting `document/compareView` = `split`, comparisons you start yourself open side by side right away; a reload after a change by another program always stays in one view.

Comparing needs the whole document: very large files (over 2 MB of text) are shown without the changes. In code blocks and the frontmatter only the new lines are marked; removed lines are not shown there. Frontmatter keys that only moved show up as removed and inserted lines.

## Folder view and search

The folder view shows the folder of the current document, filtered to Markdown files (`*.md`) and PDF files. It is not a vault and not a workspace: it's simply the folder you are in, and it follows you as you navigate. You can expand the tree as deep as you like. Inside an Obsidian vault or a Git repository mdVü checks every folder in advance for Markdown files and hides the empty ones. Elsewhere it looks only two levels ahead, so that opening something like `C:\` doesn't scan the whole drive. A folder without Markdown files within those two levels therefore stays in the tree and looks like any other; expanding it makes mdVü check it more closely. If nothing turns up, it appears greyed out without an expand arrow. The tree search and the *recently changed* filter also stop two levels below the opened folder there — except on the way to files whose change mdVü has just seen. While you search or filter, a note below the header of the folder view says so; *Search all levels* lifts the limit until you open another folder. To lift it for good, choose *Always scan all levels* in the context menu of a folder, or list folders in the setting `folderTree/fullDepth` (paths separated by semicolons): when the folder view shows such a folder or one inside it, mdVü checks, searches and watches it at all levels, just like a vault. Choose the entry again to remove the folder; on a subfolder of a listed folder it appears ticked and greyed out. Changes on disk are watched in the whole tree inside a vault, a repository or a favorite folder; elsewhere only in the folders you have expanded and in the folder of the open file.

**Recently changed.** A coloured dot behind a file shows how long ago it was changed — red within 10 minutes, orange within an hour, yellow within a day, grey within a week. A folder shows the dot of the most recently changed file inside it, even when it is collapsed. The dots update while mdVü is open, also for changes made by other programs, and a file that has just been changed or added lights up briefly. The clock ⏱ in the header of the folder view filters the tree: show only files changed in the last 10 or 30 minutes, the last hour, 24 hours, 3 days, week, month, 3 months or year. The filter stays on while you search the folder view or open another folder; it is not kept for the next start.

`Ctrl+F` opens the search strip for the main pane — the view currently showing: document, source text, CSS or print preview. `F3` and `Shift+F3` step to the next and previous hit in the main pane, wherever the focus is: in the search field, in the document, even in the folder view or the outline. So you can keep reading and press `F3` to move on.

`Ctrl+F3` searches wherever you are — the pane holding the keyboard focus gets the strip. This is how the keyboard reaches the folder view and the outline, and unlike `Ctrl+F` it also switches the strip off again. With the mouse, the **magnifier in the header** of a pane does the same for that pane.

In the **folder view** and the **outline** the strip appears above the tree. As you type, the tree is filtered — to matching files or headings — and hits are highlighted. The arrow-down key moves the focus from the search field into the tree, so you can type, then browse without touching the mouse. When you close the strip, the tree is expanded the way it was before the search.

**Just start typing** in the folder view or the outline: the selection jumps to the next visible entry whose name matches (same rules as `Ctrl+Q`: the name starts with what you type, a space stands for anything in between), and all matches are highlighted — nothing is filtered, collapsed folders stay closed. The strip above the tree shows the text and *hit / total* while the focus stays in the tree; `F3` and `Shift+F3` move to the next or previous match, `Backspace` corrects, `Esc` or a click in the tree ends it. `Ctrl+F3` widens the text to the whole tree.

**Filter this folder** — `Ctrl+Q` (or `Ctrl+Shift+F3`) is the quick way: it opens the strip for the folder you are standing in. Typing filters only that folder — the selected file and its neighbours, no subfolders; the rest of the tree stays as it is. Special characters don't count, and the name has to **start** with what you type: `dboadre` finds `[dbo].[Adresse]`, `adr` finds `Adresse.md` but not `Postadresse.md`. A **space** stands for “anything in between”: `dbo copy` finds `dbo.cn_AdCopy`. A space at the very beginning lets the first part sit anywhere: ` adr` also finds `Postadresse.md`. The `~` button — or `Ctrl+Q` again in the field — switches to Obsidian style: all characters in this order, whatever lies between (`dcac` finds `dbo.cn_AdCopy`). In quotes, the text is searched exactly as typed. Arrow Down jumps to the first match; `Ctrl+F3` widens the same text to the whole tree, and the same rules apply there. In the outline, `Ctrl+Q` filters the headings of one level.

In the **document, source text, CSS editor and print preview** the strip appears below the path bar and works like a browser's find bar: `Enter` and `Shift+Enter` step through the hits (in the document and the print preview, a further `Enter` moves into the text instead — see *Reading with the keyboard*), a counter shows *hit / total*, and all hits are highlighted at once. Three toggles refine the search:

| Toggle | Meaning |
|---|---|
| `Aa` | Match case (off by default) |
| `.*` | Read the search term as a regular expression |
| `Sel` | Restrict the search to the current selection (document only; needs a non-empty selection) |

In the **document**, mdVü always searches the whole text — including parts of very large files that haven't been displayed yet; it finds what you see (`foo` also matches `**fo**o`, but not a link address). While you type, mdVü waits until you pause briefly (0.3 seconds) and until you've entered **3 characters**, so typing stays smooth even in large documents. `Enter` and `F3` search right away, shorter terms too. A term in quotes (`"ab"`) searches for exactly that text, even if it is short or has spaces at the edges. With a very large number of hits, the first 10,000 are highlighted; the status bar tells you.

`Ctrl+F3` again or the `X` button closes the strip — highlights disappear, the folder filter is lifted. Search works as a mode: `Esc` in the document, the folder tree or on a button of the strip first takes you back into the search field; `Esc` in the field closes the strip. The search term itself is kept: `Ctrl+F` brings it back into the field, and `F3` resumes the search from the first hit. That also means `F3` can leave highlights in the document without a visible strip; `Esc` in the document clears them.

While a document search is running — the strip is open, or `F3` has left highlights — it **moves along when you open another document**: the term is searched there right away and the hits are highlighted. The view does not jump to the first hit; `Enter` or `F3` takes you there. A search you closed stays closed.

Only one strip is open at a time; switching views closes the main pane's strip (the strips above the trees stay).

In the print preview, `↓` or a further `Enter` moves the focus onto the pages: the arrow keys then step through the hits, the status bar shows `HIT 2/7`, and `Page Up`/`Page Down` and the mouse wheel keep scrolling. `Esc` goes back to the search field.

Note on the print preview: it searches what has actually been paginated. Documents cut off at the 200-page limit end there for the search as well.

## Search in files

`Ctrl+Shift+F` opens a strip that searches **all Markdown and PDF files** of an area at once. There are up to four areas; the button next to the search field shows the current one:

| Area | What it covers |
|---|---|
| Filtered in folder tree | only while the folder view is filtered (its search, the clock, `Ctrl+Q`): exactly the files the filtered folder view shows; a folder that only matches by its name counts with everything in it |
| Folder of the document | the folder of the current document with all subfolders (on a folder page: that folder); left out if it is the vault or repository itself |
| Place of the document | the Obsidian vault of the current document, otherwise its Git repository, otherwise the folder shown in the folder view (with all subfolders) |
| All favorites | every folder among your favorites at once; the hits are grouped by favorite |

The areas go from narrow to wide, and the strip always starts with the first one: the filtered folder view if a filter is on, otherwise the folder of the document. Press `Ctrl+Shift+F` once more while the cursor is in the search field (or click the area button) to move on to the next, wider area — after the last one it starts again from the first. A search of the folder view stays open while you search in files, so its filter keeps applying. The filtered area is taken when you start the search: `F5` on the result list uses the filter that is on at that moment. Other places, such as all places with one of your own [tags](#tags), go into the search text with `scope:` (see the search syntax). Selected text or the term of a running document search is filled in. `Enter` starts the search; once the result list for exactly this search is showing, `Enter` moves the focus into the list instead (`F5` searches again). `↓` always ends up in the list — if the term or the options have changed since, it searches first, so you never land in stale results. `Aa` matches case; a term in quotes (`"ab"`) searches for exactly that text. Two more toggles set word boundaries — only one of them can be on:

| Toggle | Meaning |
|---|---|
| `ab…` | Beginning of a word, also after a hyphen or punctuation: `der` finds *derzeit* and *Nord-der*, but not *oder* |
| `\|ab\|` | Whole words only |
| `.*` | Read the term as a regular expression; the word-boundary toggles do not apply then (use `\b` in the pattern). The links of the result list carry it along |

There is no search-as-you-type here: a search across thousands of files only starts when you ask for it.

The result is a **document of its own**, with its own place in the history:

- files whose **name** matches come first, even without a hit in the text;
- then the hits, grouped by folder — each file with its number of hits and up to three lines of context, the hit highlighted;
- clicking a file name opens the file at its first hit, clicking a line number opens it at exactly that hit. The document search is already filled in there, so `F3` walks on through the file. The list opens ready for the keyboard: arrow keys or `Tab` move between the hit links, `Enter` opens one (see *Reading with the keyboard*).

**Back** (`Alt+←`) returns to the result list at the place you left. The list is kept — the last five result lists are held in memory — so it looks exactly as before, even if files have changed since. `F5` on the result list searches again. Because the list is a document, you can search in it (`Ctrl+F`), print it or save it as PDF, and its outline lists the folders and files.

Large folders are searched in the background: the list grows while you read, and the footer shows the progress. Opening another document stops a running search; going back to it then searches again. Files larger than the load limit (50 MB) are searched up to that limit, like the display; the list marks them.

mdVü searches **the text you see** — in files exactly as in the document, so both count the same hits: front matter (properties) is included and marked as such in the list, but `%%comments%%`, link targets and Markdown markup are not. Obsidian's own search does find comments. Hidden folders (starting with a dot, like `.obsidian` or `.git`) are skipped, and only `*.md` files are searched.

**PDF files** are searched by their text as well. A hit shows its page (`p. 12`) instead of a line number, and the link opens the PDF at exactly that hit. PDFs without readable text (scanned pages without a text layer) and password-protected ones are listed under *Not searched*, with the reason. Reading PDFs takes much longer than Markdown files: if you search the same PDFs often, turn on *Settings → Search in files → Remember the text of PDFs* (`search/pdfTextCache`, off by default). mdVü then keeps the text it has read in a cache on this computer — unencrypted in your user profile, at most 200 MB, never for password-protected PDFs — and later searches are fast. If reading PDFs takes a few seconds while the setting is off, the result list and the strip point to it.

Conditions such as `pages:`, `role:` or `fontsize:` apply to the hits of the search terms next to them, not to the file. Markdown files have no pages, so these conditions find nothing in them. In PDFs, `line:( … )` means the same paragraph; `section:( … )` finds nothing in PDFs yet.

### Search syntax

Several words find files that contain **all** of them, in any order. The syntax follows Obsidian and GitHub:

| Input | Finds |
|---|---|
| `invoice reminder` | files with both words (in the file name or the text) |
| `invoice OR reminder` | files with one of them (`OR` in capitals) |
| `invoice -draft` | *invoice*, but not *draft* (also `NOT draft`) |
| `(a OR b) c` | parentheses group |
| `"open items"` | exactly this text |
| `/inv(oice)?/` | a regular expression |
| `#todo` | files with the tag *todo* — your own or in the document, also `#todo/subtag` |
| `tag.own:todo` | only your own tags; `tag.fm:` only the frontmatter, `tag.-fm:` all but the frontmatter |
| `tag:todo,idea` | one of the tags (comma or semicolon = or); `tag:=todo` without subtags |
| `file:readme`, `path:2026` | the file name or path contains it (`file:=readme.md`: exactly) |
| `content:invoice` | only in the text, not in the file name |
| `line:(invoice open)` | both words in the same line; `section:( … )` in the same section (from a heading to the next) |
| `invoice pages:1-3` | in PDFs: hits on pages 1 to 3 only; also `pages:-5` (up to page 5), `pages:9-`, `pages:last2`, `pages:1-3,7` |
| `invoice role:heading` | in PDFs: hits in headings; also `body`, `footnote`, `header`, `footer` |
| `invoice fontsize:>=14` | in PDFs: hits in print of at least 14 pt; `relsize:>=1.2` compares with the body text, `style:bold`, `font:helvetica` |
| `page:(invoice reminder)` | in PDFs: both words on the same page |
| `modified:>=-7d` | changed in the last seven days; also `modified:2026-10` (in October), `modified:<2026`, `modified:2026-01..2026-03`, `created:` |
| `size:>1mb` | larger than 1 MB; `size:10kb..1mb` for a range |
| `[status]` | the frontmatter has the property *status* |
| `[status:draft,review]` | the property contains one of the values; `[prio>=2]`, `[status!=done]` compare |
| `[client.name:miller]` | a nested property; through a list it means “any entry”, e.g. `[aliases:x]` |
| `scope:favorites` | search elsewhere: `vault`, `repo`, `folder` (around the area chosen in the strip), `favorites`, `#tag`; a comma for several |

Without any word (only `#todo`, `file:` …) the result is a plain list of the matching files. Apart from letters, digits and `_` — and `-` or `/` inside a word — characters are reserved: put a term like `C#`, `a&b` or `file.md` in quotes. A mistake in the search is reported in the status bar.

Dates can be written as `2026-10-19`, `2026-10` (a month), `2026-Q4`, `2026-W42` or relative to today: `today`, `yesterday`, `-7d`, `-2w`, `-3m`, `-1y` (each meaning a whole day). Compared with a period, `=` or `:` means inside it, `<` before it and `>` after it. Sizes take `b`, `kb`, `mb`, `gb`. Inside `[ … ]` you can also calculate (`[price * qty > 1000]`); `-` is always a minus there, so a property name with a hyphen goes in quotes: `["due-date"<today]`. A single word on the right is text (`[status=draft]`); `=` compares exactly, `:` ignores case and also finds parts.

`created:` is the creation date the file system reports — copying or checking out a file resets it; a `created` property in the frontmatter is more reliable (`[created<2026]`).

## Outline

Below the folder view, mdVü shows the **outline** of the current document — all headings as a tree, nested by level. A click jumps to that position in the document; the target flashes briefly so your eye finds it right away. Like the folder view, a click or the arrow keys only peek; `Enter` or a double-click makes the jump part of the history, so *Back* returns to that chapter.

For a long document, the outline is the fastest way around: no scrolling, no searching, one click. With very many headings, press `Ctrl+F3` with the focus in the outline: the strip filters it to the headings containing the search text — together with their parent headings, so you can see where they are.

## Reading with the keyboard

mdVü is a reader, so the document doesn't need a text cursor all the time — the keys are free for moving through it in **units**, much like a browser lets you tab through links. The footer always shows the active unit:

| Key | Unit | Footer | Arrow keys |
|---|---|---|---|
| `0` | Scroll | `SCROLL` | scroll like in a browser, as do `Page Up`/`Page Down` and `Home`/`End` (default) |
| `1` | Caret | `CARET` | move a text cursor by character and line, as after a click into the text |
| `L` | Links | `LINK 3/41` | `←`/`→` previous/next link in reading order, `↑`/`↓` nearest link in the line above/below |
| `H` | Hits | `HIT 2/17` | walk through the hits of the document search (`Ctrl+F`) |
| `C` | Changes | `CHANGE 2/5` | walk through the changes, only while they are shown ([Seeing what changed](#seeing-what-changed)) |

A click on the unit in the footer opens a menu with all units.

`F7` switches between scrolling and the caret (as *caret browsing* does in browsers). `Tab` and `Shift+Tab` always go to the next/previous link, whatever unit is active, and `Enter` follows the active link — or the link at the caret. The first link is the first one **on screen**, not the first one in the document; the active link is highlighted (CSS: `highlight.nav`). `↑`/`↓` really move vertically: they skip the other links of the same line and go to the closest link in the next line above or below that has one.

The way in from the search: in the document search strip, the first `Enter` searches, every further `Enter` — and `↓` at any time — puts the focus into the document with the unit *Hits*, so `←`/`→` continue through the hits. The result list of *Search in files* opens with the unit *Links*: as soon as you move into it, the first link on screen is highlighted and `Enter` opens it. The highlight stays on its target while a large search is still adding results.

A click into the text switches to the caret. `Esc` steps back the way you came: from links or hits into the field of the open search strip (document search or search in files) — a second `Esc` there closes the strip and returns you to the document in scroll mode — and without a strip straight to scrolling. The unit belongs to the place in the history: **Back** brings it back, including the active link. Following a link in the unit *Links* keeps you in it — the next document starts at its first link on screen. A link that carries a search (like the hits of *Search in files*) opens with that search instead. Keys `2` to `5` are reserved for words, sentences, paragraphs and headings. Links work in very large documents too, also in parts that haven't been displayed yet.

## Favorites

Folders you return to often — your vaults, your repositories — can be kept as **favorites**. `Ctrl+D` adds the folder shown in the folder view, or removes it again; the **star** in the toolbar is filled when the current folder is a favorite. Clicking the star (or `Ctrl+Shift+D`) opens the list: arrow keys and `Enter` open a favorite, `Del` removes the selected one. The favorites also appear in the **File** menu, and the menu of a file or folder (right-click in the folder view) adds or removes them. Search in files can search **all favorites** at once. mdVü keeps them in `favorites.yaml` next to its other settings.

## Tags

You can give files and folders your **own tags** — without changing a single file: mdVü keeps them in its settings folder, so a Git repository or someone else's vault stays untouched. Right-click a file or folder (in the folder view, on the path in the status bar, or anywhere in the open document) and choose **Tags…**: the list shows all your tags with a check mark; a click sets or removes one, and the list stays open so you can set several. **New tag…** asks for a name — letters, digits, `_`, `-` and `/`, at least one character that is not a digit; `project/mdvu` also counts as `project`. A tag on a **folder** applies to everything below it; such inherited tags appear greyed out with the folder they come from. The page of a folder shows its tags at the top.

In search in files, `scope:#tag` searches all places with that tag at once — handy for folders spread over several vaults, say every `Protokoll` folder tagged `#dailylog`. *File → Show tags* lists all tags with their places. If a place was renamed or moved while mdVü was running, its tags move along; places that can no longer be found are listed there separately, where you can assign the tags to the new location or remove them.

Tags written in a document's **frontmatter** (`tags:` or `tag:`, as a list or separated by commas) count as well — your own tags and document tags are one set of tags. At the top of the document a line shows all its tags: document tags filled, your own ones only outlined; a click lists all files with that tag in the same vault, repository or folder. With many tags, `+n` at the end shows the rest. The status bar shows the number (`#3`); a click opens the list with where each tag comes from. In the search field of *Search in files*, `#name` lists all files with that tag and narrows any search to them; `tag.own:name` counts only your own tags, `tag.fm:name` only the frontmatter (see [Search syntax](#search-syntax)). mdVü keeps your own tags in `tags.yaml` next to its other settings.

## Notes

**Notes** are a place to collect spots you want to come back to, with your own text next to them. `Ctrl+M` adds what you are looking at to the notes on the right side of the window; the focus stays where it is, so you can go on reading and collecting. What is added depends on where you are:

- **selected text** in a document or PDF: a link to the spot, followed by the text itself
- the selected **file or folder** in the folder view, or the selected **heading** in the outline
- the active **link**, when you walk through the links with the keyboard
- otherwise the open **file**, in a PDF with the current page

The context menu and the *View* menu offer the same as *Add to notes*. *Comment in notes...* also puts the cursor below the new entry, ready for your comment. Files dragged from Explorer onto the notes become links.

`Ctrl+Shift+M` shows the notes and moves the focus into them; pressed again there, it hides them. *View → Notes* does the same with the mouse. A click on a link opens the place, with the keyboard the arrow keys and `Enter` do the same.

**Writing:** double-click next to a link, press `F2` or click the pencil in the header; `Esc` ends editing. There is bold (`Ctrl+B`), italic (`Ctrl+I`), code (between backticks) and two levels of headings (`Alt+1`, `Alt+2`, back to normal text with `Alt+0`). While editing, `Ctrl`+click opens a link. Saving is automatic.

**Noted passages are highlighted** in the document and in the PDF. With the mouse over one, the status bar shows the note and your comment; *Show in note* in the context menu goes there. If the text has changed since, the highlight gets a different colour.

The icon in the header manages **several notes** (new, rename, delete, open the folder). They are Markdown files in the `notes` folder next to the other settings; your documents are never changed. If another program changes a note while you are editing it, mdVü asks which version to keep. Links in notes only lead to places in mdVü; web addresses stay plain text.

## Path bar, back and forward

Above the document, the **path bar** shows the location of the current file. Every segment is clickable: clicking a folder opens it in the folder view and shows its folder page.

**The file's own menu.** Clicking the file path in the status bar opens a menu for that file: copy the path, show it in Explorer, open it in Obsidian (inside a vault) or with another program installed for `.md` files. Right-clicking a file or folder in the folder view, or the **Obs**/**Git** badge in the status bar, opens the same menu — in the folder view also by keyboard with `Shift+F10` or the context-menu key.

mdVü navigates its history like a browser: the arrow icons in the toolbar or `Alt+←` / `Alt+→` step back and forward. **Right-clicking the arrows** opens the history list, so you can jump straight to any earlier document instead of stepping through them.

**Back takes you to where you were** — not to the top of the document. mdVü remembers the topmost visible line of text rather than a pixel position, so this still fits when the window width or zoom has changed in the meantime or the document is loaded in pieces. If the file has become shorter, you land at its end. A running search in the document comes back too: search term, options, active hit and the strip. If you closed the search with `Esc` before moving on, it won't come back either.

Links inside documents work as you'd expect: a relative link to another `.md` file opens that file; a link to a heading (`#section`) jumps within the document; an `http(s)` link opens in your browser after a confirmation. Links that lead nowhere sensible are refused rather than followed. A link of the form `mdvu:open?uri=…&find=…` or `&mark=…` opens a document and highlights matches or lines in it — see [Linking to places](markdown-support.md#linking-to-places).

**Jumps within a document are part of the history.** Following a link to a heading in the same document adds an entry, so *Back* returns you to the place the link was — with the link you came from highlighted for a moment, so your eye finds it again. The same happens when you come back from another document. The history list (right-click on the arrows) shows the heading of such an entry after the file name.

**Where a link leads.** Links that leave mdVü — web addresses and e-mail links — have their own color, so you can tell them from links within your documents before you click; mdVü still asks before it opens the browser. While the mouse is on a link, the status bar shows its target instead of the file name; in the link unit (`L`) it shows the target of the active link. The color can be changed with `a.external` in your [CSS](css-customizing.md).

## Views and windows

The document area shows the document in two views, or both side by side; the stylesheet, the print preview and the settings open their own windows:

| View | Shortcut | What it's for |
|---|---|---|
| **Markdown** | `Ctrl+1` | the rendered document — the normal view |
| **Source** | `Ctrl+2` | the raw Markdown text, syntax-highlighted, read-only |
| **Document and source** | `Ctrl+3` | both side by side, scrolling together (*View → Couple document and source*, setting `document/splitSync`); search and zoom act on the pane with the focus, `Ctrl+Shift+Space` or a double-click on a pane header maximizes it |
| **CSS** | *View → CSS* | your own stylesheet in an editor window, see [Customizing the display](#customizing-the-display) |
| **Print preview** | `Ctrl+F2` | the paginated document as it will print, in its own window |
| **Settings** | `Ctrl+,` | one window for all document windows, see [Settings](#settings) |

Stylesheet changes apply after a short pause in typing, to the document and to an open print preview; when the document changes, the preview rebuilds itself.

## Printing and PDF

mdVü comes with its own print and PDF output — no detour through a browser or a PDF printer driver:

- **Print preview** (`Ctrl+F2`): even for long documents, 100 pages are ready in a few seconds.
- **Page setup:** a strip at the top of the print preview selects the printer, the paper size (A3, A4, A5, A6, Letter, Legal) and portrait or landscape. The preview is laid out anew right away, and print and PDF use exactly this format — what you see in the preview is what comes out of the printer. *Printer setup…* opens the Windows printer settings without printing; printer, paper size and orientation chosen there are taken over. The strip belongs to the preview: `Ctrl+Shift+P` opens the preview with the focus in the strip, and its **×** or `Esc` closes the whole preview and returns to the normal view. The choice is remembered. In a narrow window the printer list gets narrower first; then *Printer setup…*, *PDF…* and *Print…* move into a menu behind **»**. Paper sizes outside the list above are not supported yet; if the printer dialog returns one, mdVü keeps the size set in the strip.
- **Zoom:** while the print preview is showing, the zoom item in the status bar belongs to it: *Fit page* (the default — the whole sheet is visible), *Fit width* or a fixed percentage. Both fit settings follow the window size; `Ctrl`+mouse wheel or `Ctrl`+`+`/`-` zoom freely. The choice is remembered.
- **Native PDF:** *View → Export as PDF* produces a true vector PDF with selectable text and a PDF outline built from the document's headings. The files are usually smaller than "Print to PDF" via a printer driver.
- **Compact images in PDF:** photos that are much finer than they appear on the page are reduced to 150 dpi when exporting, which makes the PDF considerably smaller. Screenshots and diagrams stay lossless. The resolution can be chosen in *Settings → Printing → Images in PDF* (`print/pdfImageDpi`: `original`, `300`, `200`, `150`, `96`); printing on paper is not affected.
- **Clean page breaks:** orphaned lines are taken into account — a single line of a paragraph is never left alone at the top or bottom of a page.
- **Wide tables** are fitted automatically: the font shrinks moderately (down to 70 %), anything still wider is cut off at the right page edge — so put the important columns first. Long-text columns are capped at 30 % of the page width when space is tight. The previous behaviour (squeeze all columns onto the page) is available via the setting `print/table/fit: squeeze`.
- **Print** straight from the view with `Ctrl+P`. The print dialog starts with the printer and paper from the page setup, and changes made there flow back into the preview.

Print and PDF output is always light, regardless of the dark mode setting — a dark page background would waste toner and read badly on paper. Preview, print and PDF are limited to the first **200 pages**; a red message appears in the status bar when a document is cut off.

**Messages.** Messages appear in the status bar in place of the file name: red ones matter (something is missing from the output or has failed) and stay a little longer, orange ones are hints, blue ones just confirm a key press. A small flag at the right end of the status bar opens the list of earlier messages — all red ones and the last few orange ones; it turns red while there is a red message you have not looked at yet.

## Line breaks, Obsidian and Git

By default, mdVü follows the Markdown standard (CommonMark): a single line break inside a paragraph becomes a space. A line only breaks where it ends with two spaces or a backslash `\`. Apps like Typora and Obsidian break at every line instead.

If a file lies in an **Obsidian vault** (a folder containing `.obsidian`), mdVü uses the vault's setting *Strict line breaks*, so the note looks the way it does in Obsidian. For all other files, `lineBreaks: newline` under `document:` in `settings.yaml` switches to one line, one break.

The status bar shows where a file lives: **Obs** for an Obsidian vault, **Git** for a Git repository, **Obs/Git** if both share the same folder. A click opens that folder in the folder view.

**Wikilinks** such as `[[Note]]` and embeds such as `![[picture.png]]` are resolved inside a vault the way Obsidian does it: by name, anywhere in the vault. `[[Note#Heading]]` opens the note and jumps to the heading — so does a Markdown link like `[details](note.md#installation)`. A link to a picture, such as `[[photo.jpg]]`, opens the file in its default application after a confirmation; it does not become part of the back/forward history. A PDF opens in mdVü's own view (see [PDF files](#pdf-files)). See [Markdown support](markdown-support.md#wikilinks) for the details.

## Converting an HTML file to Markdown

> [!WARNING]
> The converter is a preview. The menu command, the `/convert` switch and the format of `mdvu-converter.yaml` may change before the final version, or the converter may be removed again. Do not build on it for anything that has to last.

*Tools → Convert HTML file to Markdown* turns a web page you have saved on your computer into a Markdown file. Choose the HTML file, then where to save the result — mdVü suggests the same folder, so that relative images and links of the page keep working — and the new file opens right away. mdVü reads only the file you picked: nothing is downloaded, images and links stay as references. Scripts, styles and comments are left out. Pages that build their content with scripts convert poorly — save them from the browser as "web page, HTML only" after they have loaded.

**Links within the page** keep working as far as Markdown allows. Markdown can only jump to headings, so a link to a definition or a paragraph leads to the heading of the section that contains it; a link whose target lies before the first heading becomes plain text.

**Settings for a page.** Web pages mark notes, warnings and code languages in their own ways — HTML has no standard for them. To carry such details over, put a file named `mdvu-converter.yaml` next to the HTML file:

```yaml
callouts:            # element.class → callout type
  p.note: note
  p.warning: warning
  div.example: example
languages:           # class on <pre>/<code> → language of the code block
  js: javascript
  idl: webidl
skip:                # leave these elements out entirely
  - div.advert
links:               # address of another page → its HTML file in this folder
  - url: https://example.org/other/
    file: other.html
```

- A **selector** is `element.class`, or just the class name for any element; class names are case-sensitive.
- **Callouts** work for block elements such as `p` and `div`, not inside tables. The types are the ones mdVü knows from Obsidian (`note`, `warning`, `example`, `tip`, `danger` …).
- **Languages** are looked up on `<pre>` and the `<code>` inside it; the usual `language-…` classes are recognized without an entry.
- With **links**, a link to another page you have also saved points to its Markdown version afterwards (`other.md`), including the heading its anchor belongs to. mdVü reads the other HTML file for that, so the order in which you convert the pages does not matter — but convert all of them with the same settings file. A link matches when its address starts with `url`. If the file is missing, the link stays as it is.
- **skip** also removes elements inside a line of text, such as `a.logo` or `img.icon`.

**Relative links and images.** If the address of the page is known, relative targets of links and images are resolved against it: `/images/a.svg` becomes `https://example.org/images/a.svg`, so they still lead somewhere from the Markdown file. The address comes from `base:` or, without it, from the `links` entry whose `file` is the page being converted — a settings file that lists the page itself under `links` therefore turns its relative links into absolute ones. Links within the page (`#section`) and targets such as `mailto:` stay as they are; a link to the page itself without an anchor keeps the address of the original.

**Header and note.** Three more sections add a header and a note to every converted page:

```yaml
base: https://example.org/doc/      # address of the page, if "links" does not name it
vars:                               # your own values, for all pages
  publisher: Example Org
frontmatter:                        # YAML header of the Markdown file
  title: "{{ title }}"
  source: "{{ url }}"
  tags: [reference, example]
banner:                             # a note at the top of the page
  callout: info                     # optional; without it a plain paragraph
  title: Unofficial copy            # optional title line of the callout
  position: after-title             # after-title (default) or top
  text: |
    Converted from [{{ title }}]({{ url }}) on {{ date }}.
```

- **frontmatter** becomes the YAML header of the Markdown file, with your keys in your order. Values are texts or lists of texts; mdVü adds quotation marks where YAML needs them.
- The **banner** `text` is Markdown and may have several paragraphs, but no headings. `after-title` puts it right after the first level-1 heading, or at the top if the page has none; `title` only counts together with `callout`.
- **Placeholders** work in `frontmatter` values and in the banner: `{{ title }}` (the `<title>` of the page, otherwise its first heading), `{{ url }}` (address of the page, empty if unknown), `{{ file }}` (name of the HTML file), `{{ date }}` (day of the conversion) and `{{ retrieved }}` (day the HTML file was last changed, both as `YYYY-MM-DD`), plus every name from `vars`. A name that does not exist stops the conversion with a message.
- A `links` entry can carry its own `vars:` for values that differ from page to page, such as the version a page was saved at.
- Filters and conditions work too, for example `{{ snapshot[:7] }}` or `{% if url %}…{% endif %}`. In the settings file, put a value that starts with `{{` in quotation marks.

If the settings file contains a mistake, the conversion stops with a message instead of silently ignoring it.

The same conversion is available from the [command line](#command-line), for scripts that rebuild a set of pages.

## Dark mode

*View → Dark Mode* switches the whole UI including the document. The setting is remembered.

Dark mode in the document is entirely CSS-driven: the built-in dark stylesheet is layered on top of the light one. This matters when you write your own CSS — see [Customizing with CSS](css-customizing.md), which explains why a colour you set only for dark mode can "stick" when you switch back.

## Frontmatter

*View → Show Frontmatter* shows or hides the YAML header at the top of a file; the setting is remembered. When it is hidden, a single line — `--- frontmatter (5 lines) ---` — stays in its place, so you can see that the file has one; a click on that line shows it again. While you step through search hits (unit `HIT`), the frontmatter is always shown in full, so a hit inside it is never invisible. Print, preview and PDF leave a hidden frontmatter out completely. Besides the YAML header between `---` lines, mdVü also recognizes the TOML header between `+++` lines used by Hugo and Zola; it is shown and hidden the same way, but its properties do not count yet for tags, aliases and `[ ]` in the search.

## Screen readers

mdVü draws the document itself, and screen readers (NVDA, JAWS, Narrator) cannot read that view yet. Until they can, `Ctrl+Shift+B` (*View → Read in browser*) opens the current document as a web page in your default browser — with headings, lists, tables and links that every screen reader handles well. The page is written to a temporary folder; nothing leaves your computer. The folder view and the outline already work with screen readers: they announce the name of the selected file or heading.

## Customizing the display

*View → CSS* opens your own stylesheet in an editor window, which is applied on top of the built-in defaults. Use it to adjust things like font, font size, colours and spacing. The file (`user.css`) lives in the settings folder and survives updates. `Ctrl+S` saves; closing the window saves as well.

On first start it is pre-filled with a comment and one line:

```css
@import "builtin:default.css";
```

That line is the switch for the built-in design. Keep it and your rules are layered on top of the defaults. Delete it from a non-empty `user.css` and mdVü loads neither the default stylesheet nor its dark counterpart — you are designing from scratch.

Good to know: mdVü deliberately supports only a **subset** of CSS — not everything a browser can do with HTML5. The scope is intentionally kept small; that's exactly where mdVü's speed and low memory footprint come from. Tip: specify font sizes in `pt` so the display scales cleanly with screen DPI.

The full reference with worked examples is in [Customizing with CSS](css-customizing.md).

## Settings

*Help → Settings*, the gear in the toolbar or `Ctrl+,` open the settings window — one for all document windows, in front of the window it was last opened from. It lists every setting with a short explanation, grouped by topic; settings you will rarely need follow under *Advanced* at the end of each group. Changes apply right away and are saved immediately — where a setting only takes effect for the next document, in new windows or after a restart, it says so. `↺` restores the default.

**Language:** mdVü speaks English, German and French. *Language* at the top of the settings window chooses the language of the user interface; by default it follows the display language of Windows, and a change takes effect after a restart. The built-in manual (`F1`) is available in English and German.

**Finding a setting:** when the window opens, the cursor is in the filter field at the top. Type a few letters and only the matching settings remain. Every word you type has to match; mdVü looks in the name, the explanation, the key (such as `print/table`) and the choices of a list. A word that matches a group heading shows the whole group, and `"two words"` looks for the words together.

**With the keyboard:** `↓` (or `Enter`) leads from the filter into the list. The arrow keys then go from setting to setting; the current one is highlighted, and the status bar shows `SETTING 3/27`. `Enter` or `Tab` step into the controls of that setting — `Tab` moves between them, `Space` switches a check box or option, and the status bar shows `EDIT`. `Enter` or `Esc` take you back to the list; in a single-line text field, `↑` and `↓` also accept the input and move on to the next setting. `Esc` in the list returns to the filter. In the filter, `Esc` first clears the text, a second `Esc` closes the settings window.

### The settings file

Behind the page, everything is kept in the settings folder:

```
%APPDATA%\m3worksde\mdVu
```

In [portable mode](#portable-use) it is the program folder instead. It contains `settings.yaml` (your settings), `state.yaml` (what mdVü remembers by itself: recent files, window size, the license acceptance), `user.css` (your stylesheet), `favorites.yaml` (your favorites), `tags.yaml` (your own tags) and the folder `notes` (your [notes](#notes)). A click on the path of `settings.yaml` in the settings window shows the file in Explorer.

Values are written through immediately — mdVü never loses a setting on a crash. You may edit `settings.yaml` by hand, even while mdVü runs: before it saves a change of its own, it reads the file again, so your edit is kept. Comments of your own are not kept, though — mdVü writes the file anew, with a short description above every value. Only values that differ from the default are stored; a deleted line means the default applies again. If the file contains an error, mdVü starts with default values and does not overwrite it.

Keys are hierarchical: every part before a slash is a group in the file. `document/tableImageMaxWidth` set to 600 therefore looks like this:

```yaml
document:
  # Largest width of an image in a table cell, for images without a width of
  # their own. 0 = natural size.
  # 16..4000 px, 0 = off. Default: 400
  tableImageMaxWidth: 600
```

The settings worth knowing about (`settings.yaml`):

| Key | Meaning |
|---|---|
| `document/showChanges` | show what changed when the open file is reloaded after a change by another program (`true`, default) or just reload (`false`) — see [Seeing what changed](#seeing-what-changed) |
| `document/compareView` | how a comparison you start yourself is shown: `inline` (default, in one view) or `split` (side by side) |
| `document/showRemoved` | removed blocks and words while changes are shown: `fade` (default: hidden 5 seconds after an automatic reload), `show` (always) or `hide` (never) |
| `document/showFrontmatter` | show the YAML header in full (`true`, default) or collapse it to one line — written by *View → Show Frontmatter* |
| `document/lineBreaks` | line breaks outside an Obsidian vault: `standard` (default, Markdown standard) or `newline` (every line break breaks, as in Typora). Inside a vault, the vault's own setting applies. Takes effect on the next start |
| `document/tableImageMaxWidth` | maximum width of an image in a table cell, in pixels (default 400); `0` shows images at their natural size. Applies only to images without a width of their own (`![[image.png\|300]]`). Takes effect on the next start |
| `start/page` | page shown at start, as a link such as `mdvu:open?uri=m3-mdvu:start.md&nav=links` — any file or page works, e.g. `mdvu:open?uri=C:/Notes/Index.md`. Empty means the welcome page; after the first session in which you opened a file, mdVü fills in the start page once and never touches the value again. A file passed on the command line (double-click in Explorer) always wins |
| `open/inOpenVault`, `open/inShownFolder`, `open/loose`, `open/other` | what happens when mdVü is already running and a file or folder is opened from outside — one key per case: it lies in a vault or repository open in the window; it lies in the folder shown in the folder view; it lies in no vault or repository; it lies in a vault or repository that is not open. Values: `match` (into the window the case refers to), `reuse` (into the most recently used window), `loose` (into the window that shows a file outside any vault or repository, otherwise a new one), `window` (a new window), `instance` (a separate mdVü). Defaults: `match`, `match`, `loose`, `window` |
| `open/quickOpenFolder` | what choosing a folder in *Quick open* (`Ctrl+O`) does: `browse` (default) steps into it in the list, `open` shows the folder page. Takes effect on the next start |
| `folderTree/hideSystem` | hide the Windows folder and hidden system folders at the root of a drive (`$Recycle.Bin`, `System Volume Information` …) in the folder view and don't scan them. `true` (default) or `false` |
| `folderTree/fullDepth` | folders the folder view checks, searches and watches at all levels, like a vault — paths separated by semicolons, e.g. `C:\Notes;D:\Projects`. Applies to a listed folder and every folder inside it. Also set from the context menu of a folder (*Always scan all levels*). Default empty |
| `folderTree/hideDot` | hide files and folders whose name starts with a dot (`.git`, `.obsidian`, `.trash` …) in the folder view; mdVü then doesn't look inside them either, which keeps large vaults and repositories fast. `true` (default) or `false`. Takes effect on the next start |
| `folderTree/showPdf` | show PDF files in the folder view next to the Markdown files; mdVü opens them in its own view. `true` (default) or `false` |
| `search/pdfTextCache` | keep the text that search in files reads from PDFs in a cache on this computer (at most 200 MB, unencrypted in your user profile, never for password-protected PDFs): `false` (default) or `true` |
| `appearance/language` | language of the user interface: `system` (default, follows Windows), `en`, `de` or `fr`; takes effect after a restart |
| `appearance/theme`, `appearance/mode` | named stylesheet and light/dark/system — written by the Dark Mode command |
| `print/paper` | paper size: `A3`, `A4` (default), `A5`, `A6`, `Letter`, `Legal` — written by the page setup strip |
| `print/orientation` | `portrait` (default) or `landscape` |
| `print/printer` | printer name; empty means the Windows default printer |
| `print/table/fit` | how wide tables are fitted: `shrink` (default) or `squeeze` |
| `print/table/maxColPct` | maximum width of a long-text column in percent of the page (default 30) |
| `print/table/minFontPct` | how far the font may shrink when fitting, in percent (default 70) |
| `print/pdfImageDpi` | resolution images are reduced to in PDF export: `original` (no reduction), `300`, `200`, `150` (default), `96` |
| `print/pdfJpegQuality` | quality of reduced photos, 50–100 (default 85) |
| `performance/textCache/minMB`, `performance/textCache/maxMB` | memory for the text cache in MB (defaults 8 and 16): up to the lower value nothing is discarded, the upper value is a fixed limit (`0` = no limit). A larger cache keeps pages you return to fast. Takes effect on the next start |
| `performance/textCache/idleMinutes` | after this many minutes without navigation the text cache shrinks one step, at most to halfway between the two values, so a window left open gives memory back (default 5, `0` = off) |
| `performance/imageCache/maxMB` | memory for decoded images in MB (default 64, at least 8). Images are kept at the size they are shown, so scrolling and returning to a page do not decode them again. Takes effect on the next start |
| `performance/images/wicDecoder` | decode PNG and JPEG with the Windows image decoder, which is considerably faster (default `true`); `false` uses the previous built-in decoders — a way out if an image looks wrong |
| `performance/emojiCache/diskMB` | size limit in MB for the file in which mdVü keeps colour emoji once they have been drawn (default 16, `0` = off). Drawing an emoji for the first time takes several milliseconds; with the file, a restart does not draw them again. The file lies in `%LOCALAPPDATA%\m3worksde\cache\emoji` (portable: `cache\emoji` next to the program) and may be deleted at any time. Takes effect on the next start |
| `performance/resize/budgetMs`, `performance/resize/settleMs`, `performance/resize/refreshMs` | timing of the re-layout while a window is being resized |
| `developer/footerWindowSize` | show the window size (`w: … h: …`) as the first item of the status bar — a help for screenshots and testing. `false` (default) or `true`. Takes effect on the next start |

What mdVü remembers by itself (`state.yaml`, not meant for editing):

| Key | Meaning |
|---|---|
| `folder/current` | folder restored on the next start |
| `mru/files`, `mru/folders` | recently used files and folders |
| `view/zoom` | document zoom in percent (default 100); the closest step applies — written when you zoom |
| `window/size` | window size from last time as `width,height,maximized` (at 100 % scaling); the position is left to Windows. Next to it mdVü keeps one entry per screen size, such as `window/size.2560x1440`, so each of your screens gets its own size back |

## Limits

mdVü has a few deliberate hard limits. They exist so that an unusual file cannot freeze the program:

| Limit | Value | What happens |
|---|---|---|
| File size | 50 MB | only the beginning is displayed, with a yellow banner at the top |
| Pages in preview / print / PDF | 200 | output is cut off, with a note in the status bar |
| Single paragraph | 100 KB | an over-long paragraph is split (this affects generated files, not hand-written prose) |
| Search in files | 500 files | the result list stops there, with a note to narrow the search |
| Folder view, checked in advance | 2 levels below each folder | folders without a match stay visible, empty ones appear greyed out once expanded; tree search and filter look 2 levels below the opened folder; no limit inside an Obsidian vault or a Git repository |

## Keyboard shortcuts

| Key | Function |
|---|---|
| `Ctrl+O` | Quick open: file by name or alias (again in the field: next area) |
| `Ctrl+Shift+O` | Open file (dialog) |
| `Ctrl+N` | New window with the current document |
| `F1` | Manual |
| `Ctrl+F` | Search in the main pane |
| `F3` / `Shift+F3` | Next / previous hit in the main pane |
| `Ctrl+F3` | Search in the focused pane on/off (incl. folder view and outline) |
| `Ctrl+Q` / `Ctrl+Shift+F3` | Filter this folder: only the current level of the folder view or outline (again in the field: Obsidian style) |
| `Ctrl+Shift+F` | Search in files (filtered folder view, folder, vault/repository, favorites; again in the field: next area) |
| `Esc` | Back into the search field; in the field: close the search strip / clear the highlights / back to scrolling |
| `0` / `1` / `F7` | Document: scroll / caret / switch between them |
| `L` / `H` / `C` | Document: walk through links / search hits / changes with the arrow keys |
| `Tab` / `Shift+Tab` | Document: next / previous link |
| `Enter` | Document: follow the active link |
| `Ctrl+C` | Document: copy the selection — as text, and with formatting for Word, Outlook & Co. Images go along as links to the original files (in their original format); Word embeds them when pasting. In a table the cells are separated by tabs, and cut-off rows are filled with empty cells, so the columns stay in place in Excel; the formatted version is a table of just the selected rows |
| `Ctrl+Shift+C` | Document: copy the selection as Markdown |
| Right mouse button | Document: menu with Copy, Copy as Markdown, Back and Forward; inside a table also the three *Copy table as …* entries |
| *Copy* on a code block | Appears at the top right while the mouse is over a code block; copies the whole code as plain text |
| *Copy ▾* on a table | Appears at the top right while the mouse is over a table; copies the whole table as Markdown, as text (tab-separated, for Excel) or as HTML (formatted for Word, Outlook & Co.) |
| `Ctrl+mouse wheel` | Document: zoom (50–200 %). A click on the zoom value in the footer offers all steps; the zoom is kept for the next start |
| `F5` | Reload document (ends the display of changes) / search again on the result list |
| `F6` | Switch between panes (tree / document / editor / notes) |
| `Ctrl+Shift+E` | Go to the folder view |
| `Alt+←` / `Alt+→` | Back / forward (also `AltGr+←` / `AltGr+→`, one-handed next to the arrow keys) |
| Mouse side buttons | Back / forward |
| `F10` / `Alt` | Menu bar by keyboard: `←`/`→` choose a menu, `Enter` opens it, `↑`/`↓` + `Enter` run an entry, a letter jumps to it, `Esc` steps back. `Alt`+initial letter opens a menu directly |
| `Ctrl+D` | Add/remove the current folder as favorite |
| `Ctrl+Shift+D` | Show favorites |
| `Ctrl+M` | Add the current place, selection or link to the notes |
| `Ctrl+Shift+M` | Show the notes with the focus in them; with the focus there: hide them |
| `Ctrl+,` | Settings |
| `Ctrl+1` | Markdown view |
| `Ctrl+2` | Source view |
| `Ctrl+3` | Document and source side by side; both scroll together unless *View → Couple document and source* is switched off; right-click a selection → *Show in source* / *Show in document* selects the same text on the other side |
| `Ctrl+Shift+Space` | Maximize the active pane of the side-by-side view, or restore it (also: double-click its header) |
| `Ctrl+F2` | Print preview (`Esc` closes it) |
| `Ctrl+P` | Print |
| `Ctrl+Shift+P` | Print preview with the focus in the page setup strip |
| `Ctrl+Shift+B` | Read the document in the browser (for screen readers) |

## Command line

```
mdvu.exe "C:\Notes\Readme.md"     open a file
mdvu.exe "C:\Notes"               open a folder
mdvu.exe /print "Readme.md"       open the print preview
mdvu.exe /pdf "Readme.md"         export as PDF (with a save dialog)
mdvu.exe -accepteula              accept the license non-interactively
mdvu.exe /convert page.html       convert an HTML file to Markdown, no window
```

The first parameter may be a file or a folder; a file is opened, a folder shown in the folder view. This is also the mechanism behind the Explorer file association.

If mdVü is already running, a file or folder may go to the open window instead — see *mdVü already running* under [Opening files](#opening-files) and the `open/…` settings. `/print` and `/pdf` always start an mdVü of their own, even if one is already running; they are what *Print with mdVü* and *Export as PDF with mdVü* in the Explorer context menu call. `/pdf` asks for the target in a save dialog and closes the window afterwards – so it is not suited for creating PDFs unattended in a script.

`/convert` writes the Markdown file next to the HTML file (`page.md`), or to the path given as a second parameter, and then ends without opening a window: exit code 0 means converted, 1 the conversion failed, 2 the call was incomplete or the file is missing. A `mdvu-converter.yaml` next to the HTML file applies as in the menu command — see [Converting an HTML file to Markdown](#converting-an-html-file-to-markdown). The converter is a preview; the switch may change or be removed. mdVü is a window program, so a script should wait for it explicitly, for example `Start-Process mdvu.exe -ArgumentList '/convert','page.html' -Wait -PassThru` in PowerShell.

`-accepteula` is meant for unattended setups where the first-start dialog would be in the way — it records the acknowledgement exactly as clicking *Accept* would.

## Troubleshooting

**Double-clicking an `.md` file still opens the old program.**
Windows keeps its own user choice for file types, which takes precedence over an application's registration. Right-click the file → *Open with* → *Choose another app* → mdVü → *Always*. After that the association sticks.

**A picture in the document isn't shown.**
mdVü resolves relative image paths against the document's own location, so a picture must be reachable from there. Images from the internet are not fetched — the program has no network access at all. Supported formats are the usual Windows ones (PNG, JPEG, GIF, BMP, TIFF, SVG); an unreadable file is skipped rather than reported.

**My CSS rule has no effect.**
The most common causes are: a unit the engine cannot resolve (use `pt`, `px`, `mm`, `cm` or `in` — *not* `em` or `%` for sizes), a selector for something the document doesn't produce, or the `@import` line having been removed from `user.css`. The [CSS documentation](css-customizing.md) has a checklist for exactly this.

**The document looks fine on screen but wrong on paper.**
Print, preview and PDF use a separate stylesheet and are always light. Rules that only exist in your dark-mode block have no effect there.

**The window is dark but the document stayed white** (or vice versa).
Switch dark mode off and on again. If it persists, it's worth reporting — please mention whether it happened right after the first start.

**The program crashed.**
mdVü writes `mdvu.crash.log` next to the executable — after a normal installation that is `%LOCALAPPDATA%\Programs\mdVu`. If that folder is read-only (for example a portable copy below *Program Files*), the file goes to `%TEMP%\{mdvu.exe}` instead — type the folder into the Explorer address bar to get there. The file contains the error location and code addresses, no document content. Nothing is sent anywhere — mailing it in is entirely your decision, and it makes fixing the bug much more likely.

### Performance page

*Help → Performance* shows what mdVü measured in the current session: how long pages took to load and to appear (last page, average of the last ten, whole session), how much of that went into images, how long scanning an Obsidian vault took, and for each of the last ten pages its size, images, chunks and layout elements. Below that are the caches and the memory in use. `F5` refreshes the values. The page is handy to attach when you report that something feels slow.

### Diagnostics page

*Help → Diagnostics* lists the history of the current session — every place you can go back to, with the reading position stored for it — and the folders mdVü uses (settings, folder view, temporary files, cache). A click on a path shows it in Explorer after a confirmation. `F5` refreshes the page. Like the performance page, it is meant for looking into a problem or attaching to a report.

## Uninstalling

**Installed with the setup:** *Settings → Apps → mdVü → Uninstall*. This removes the program, the installed documentation, the Start menu entries and the file association. Your settings stay, in case you install again.

**Without the setup:** delete `mdvu.exe` — if you had registered it for `.md` files, use *File → Remove Markdown registration* **before** deleting the EXE.

To remove the rest as well:

- the settings folder `%APPDATA%\m3worksde\mdVu` (settings, favorites, tags, notes and your `user.css`)
- the registry key `HKCU\Software\m3worksde\mdVu` (the license acknowledgement)

That's everything mdVü ever touches. In [portable mode](#portable-use), deleting the program folder is all there is to it — unless you removed a registration from an earlier installed copy, nothing was written elsewhere.

---

*mdVü is provided free of charge and "AS IS"; no warranty is given for freedom from defects or fitness for a particular purpose. See [LICENSE](../LICENSE.md).*
