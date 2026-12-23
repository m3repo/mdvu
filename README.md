![mdVü|860](docs/img/welcome-banner.svg)

# mdVü — a Markdown viewer for Windows

*[Deutsche Version](README.de.md)*

**Reading is not writing.** If you just want to look up a note, skim a document or simply *view* an `.md` file someone sent you, you don't need an editor with plugins, vaults and sync — you need a program that starts instantly, shows the file and gets out of your way.

That's what mdVü is built for.

**[Download the latest release](https://github.com/m3repo/mdvu/releases/latest)** — free · Windows 10/11 · installer, single signed `mdvu.exe` or portable ZIP · [more on the website](https://smart-software-tools.com/mdvue/)

![Leafing through an Obsidian vault in mdVü: callouts, pictures and charts, every note there at once](docs/img/mdvu-folder-walkthrough.gif)



## What makes it different

- **Lean** — a single EXE under 15 MB. No framework, no runtime, no browser engine. Install it in seconds without admin rights, or just copy it anywhere and run it.
- **Fast** — a native Windows application with its own layout engine. Large documents open without a noticeable wait; a 100-page print preview is ready in seconds.
- **Light on memory** — a fraction of the RAM that Chromium-based editors need, because there is no Chromium.
- **Offline and quiet** — mdVü does not import a single networking DLL. No telemetry, no update pings, no accounts. Every release is [verified against a baseline of its own imports](#privacy-and-security) before it is signed.
- **Real print and PDF output** — a true vector PDF with selectable text, produced directly, without a detour through a browser or a PDF printer driver.
- **Made for note collections** — open a whole Obsidian vault or Git repository as a tree and leaf through it with the arrow keys; every note is there at once. Wikilinks, image embeds, callouts and `==highlights==` work as in Obsidian, and `Ctrl+Shift+F` searches all files.
- **A companion, not a replacement** — Obsidian, Typora and VS Code stay in charge of writing. mdVü is the tool for the quick look: double-click in Explorer, read, done.

## Features at a glance

| | |
|---|---|
| **Formats** | GitHub-flavoured Markdown, plus Obsidian callouts, wikilinks and image embeds — see [Markdown support](docs/markdown-support.md) |
| **Charts** | Pie, bar, line and sequence diagrams from Mermaid code blocks — a slimmed-down subset, drawn natively without JavaScript, crisp in print and PDF — see [Charts](docs/markdown-support.md#charts-mermaid-subset) |
| **Folder view** | Tree of the current folder — or of the whole Obsidian vault or Git repository it belongs to — with live refresh, coloured dots for recently changed files, a page per folder, incremental search (`Ctrl+F3`) and arrow-key browsing. Fast even in vaults with thousands of notes |
| **Tags** | Tag files and folders without changing them — your own tags live in mdVü's settings, folder tags apply to everything below; frontmatter tags count too. A tag line at the top of each note, and search in files by tag |
| **Notes** | `Ctrl+M` collects places, passages and links in a side bar where you add your own text; noted passages stay highlighted in documents and PDFs, the files themselves are never changed — see [Notes](docs/manual.md#notes) |
| **Outline** | All headings of the document as a tree; clicking jumps to the spot and flashes the target |
| **Navigation** | Browser-style back/forward with history list, clickable path bar, working links between documents |
| **Print & PDF** | Print preview, native PDF export, automatic fitting of wide tables, orphan-aware page breaks |
| **Dark mode** | Whole UI and document; print, preview and PDF stay light on purpose |
| **Your own look** | A `user.css` layered over the built-in stylesheet — see [Customizing with CSS](docs/css-customizing.md) |
| **Windows integration** | Drag & drop, command line, per-user `.md` file association (no admin rights) |
| **Auto-reload** | The open file reloads by itself when another program changes it — scroll position preserved |
| **Screen readers** | First steps: the folder view and the outline can be used with a screen reader (tested with Narrator); **Read in browser** (`Ctrl+Shift+B`) opens the document as a web page for your screen reader. Full accessibility is a declared goal — see [Screen readers](docs/manual.md#screen-readers) |

![mdVü main window|620](docs/img/mdvu-screenshot-main-en.png)

## Documentation

| Document | What's in it |
|---|---|
| [Manual](docs/manual.md) | The full manual: opening files, folder view, outline, printing, PDF, dark mode, keyboard shortcuts, settings |
| [Markdown support](docs/markdown-support.md) | Exactly which syntax is rendered — and what deliberately isn't |
| [Customizing with CSS](docs/css-customizing.md) | The supported CSS subset, the pitfalls, and worked examples for `user.css` |
| [Sample files](samples/) | Markdown files to try things out with, including a syntax-highlighting showcase |
| [Changelog](CHANGELOG.md) | What changed between versions |

The manual also ships inside the program: press `F1`. It is also [online on the website](https://smart-software-tools.com/mdvue/manual/).

## Requirements

- Windows 10 or 11, 64-bit (from 1.2 a 64-bit application; up to 1.1 a 32-bit one)
- No .NET, no Visual C++ redistributable, no WebView2 — the EXE is self-contained
- Roughly 15 MB of disk space

Settings live in `%APPDATA%\m3worksde\mdVu` and the one-time license acknowledgement in `HKCU\Software\m3worksde\mdVu`. Nothing else is written outside the program folder; removing those two removes every trace. In [portable mode](docs/manual.md#portable-use) not even that — everything stays next to the EXE.

## Download

Releases are published on the [Releases page](https://github.com/m3repo/mdvu/releases/latest), all code-signed. `mdvu-<version>-setup.exe` installs for your user only, without admin rights, with a Start menu entry and — if you like — the `.md` file association; uninstall it under *Settings → Apps*. Prefer no installation? Take `mdvu.exe`, put it wherever you like and run it. For a USB stick or a tools folder take `mdvu-<version>-portable.zip`: it keeps settings, favorites and `user.css` in the program folder ([Portable use](docs/manual.md#portable-use)). Every release lists the SHA-256 of the file and a link to its VirusTotal report, so you can check that what you downloaded is what was published here.

Using [Chocolatey](https://community.chocolatey.org/packages/mdvu)? `choco install mdvu` installs the same signed setup silently; `choco upgrade mdvu` keeps it current. Optional: `--params "'/NoAssociation /NoDocs /DesktopIcon'"`.

## Feedback

The program is provided free of charge and "AS IS" — see [LICENSE](LICENSE.md).

Feedback is genuinely welcome: what feels wrong, what is missing, what breaks. Please [open an issue](https://github.com/m3repo/mdvu/issues) for anything reproducible — that way other users see it too. For crash logs (`mdvu.crash.log`, see [Privacy and security](#privacy-and-security)) or anything you'd rather not post publicly, mail to `mdView@outlook.de` (the address predates the rename and still works).

## Privacy and security

- **No network access.** mdVü contains no HTTP, socket or update code. Its PE import table is checked against a versioned baseline before every release, in both the static and the delay-load table, and the binary is additionally searched for networking DLL names and COM identifiers as plain text — so a library sneaking in through a `LoadLibrary` detour would be caught too.
- **No telemetry, no accounts, no cloud.** Documents you open never leave your machine.
- **Signed releases.** Every published EXE is code-signed and timestamped. Windows SmartScreen may still warn on a freshly published build until the signature has built up reputation — that is a matter of download count, not of the signature being invalid.
- **Crash reports stay with you.** On a serious internal error mdVü writes a short technical report (error code and code addresses, no document content) to `mdvu.crash.log` next to the EXE or, if that folder is read-only, to its temporary folder. Nothing is sent anywhere; you decide whether to mail it.
- **Temporary files stay local.** Some functions need working copies, for example reading a document in the browser. They go to `%TEMP%\{mdvu.exe}` — a folder only your Windows account can read and that Windows may clear at any time.

## AI assistance

mdVü is a one-person project, and AI tools are part of the everyday toolchain — they help with parts of the source code, with text, and with some of the graphics. Nothing ships unread: the design decisions are mine, and everything in the program and in this documentation is reviewed and maintained by hand.

## Support mdVü

If mdVü is useful to you, a ⭐ **star** on this repository or a mention to a colleague helps a lot — that is how others find it. Thank you!

## More tools

mdVü is one of the [Smart Software Tools](https://smart-software-tools.com/) — the website lists the other tools by the same author, such as pdfMole and binMole.

## Licensing

Three different things live under one roof here:

| What | License |
|---|---|
| The program (`mdvu.exe`) | Free of charge, proprietary — [LICENSE](LICENSE.md) (includes third-party component notices) |
| Documentation in this repository (`README*`, `docs/`) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| Sample files (`samples/`) | [MIT](https://opensource.org/licenses/MIT) — copy them into your own projects freely |

The source code of mdVü is not published.

---

© 2026 Martin Niedergesäß
