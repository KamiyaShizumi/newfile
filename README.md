<p align="center"><img src="brand/final/app-icon-1024.png" width="80" height="80" alt=""></p>

<h1 align="center">NewFile</h1>

<p align="center">Create a file right where you’re working in Finder.</p>
<p align="center"><strong>English</strong> · <a href="README.zh-Hans.md">简体中文</a></p>
<p align="center"><a href="https://github.com/KamiyaShizumi/newfile/releases/latest/download/NewFile.dmg"><strong>Download NewFile.dmg</strong></a> · <a href="https://github.com/KamiyaShizumi/newfile/releases/latest">Release notes</a> · <a href="https://github.com/KamiyaShizumi/newfile/releases/latest/download/NewFile.dmg.sha256">SHA-256</a></p>

NewFile adds **New Text File** to Finder’s right-click menu. Turn on Markdown or add a type of your own, give it a template, and the next file starts with the content you need.

This is the **Simplified Chinese fork** of [mariusgm/newfile](https://github.com/mariusgm/newfile). It localizes the app and Finder extension, picks up newly mounted local drives, and keeps settings a click away in the Mac menu bar without a Dock icon. The app is called **NewFile** in both languages.

## Install on an Apple silicon Mac

**Requires macOS 13 or later · ARM64 only.** The DMG contains the built app; you don’t need Xcode, Homebrew, or an install script.

1. Open [NewFile.dmg](https://github.com/KamiyaShizumi/newfile/releases/latest/download/NewFile.dmg), then drag **NewFile** onto **Applications**.
2. Open **NewFile** from Applications. In its setup window, use the button that opens System Settings and enable the **NewFile** extension. If you’ve closed the window, click the **page with a plus** in the menu bar → **Open NewFile**.
3. In Finder, right-click the background of a local folder and choose **New Text File**. Finder selects `New Text File.txt`; if it exists, you’ll get `New Text File 2.txt`.

> **Signing:** the [0.2.7 menu-bar release](https://github.com/KamiyaShizumi/newfile/releases/tag/v0.2.7-zh-hans.1) contains an Apple Development–signed app; it is not notarized by Apple. If macOS blocks the first launch, verify the source and checksum on the release page. Only if you trust it, use **System Settings → Privacy & Security → Open Anyway**. Extension loading has not been verified on every Mac.

<details>
<summary>Already using NewFile, or can’t find the extension?</summary>

When upgrading, quit the old copy before replacing it. Launch NewFile from **Applications**, not from the mounted disk image. On macOS 27, go to **System Settings → General → Login Items & Extensions → By Category** and click the info button next to **File Providers** to find NewFile.

</details>

## Make the menu yours

| If you want to… | In NewFile… |
| --- | --- |
| Write Markdown in the current folder | Open **Settings…** from the menu bar and enable `.md`. Choose **New Markdown** in Finder to create `Untitled.md`. |
| Start every note with the same text | Edit the type’s starter template. New files can start with YAML front matter, a JSON skeleton, or any text you reuse. |
| Keep the right-click menu short | Enable only the types you use, drag them into order, or group them under **New File**. Labels and default filenames are editable. |

**Using iCloud Drive?** Add the Finder toolbar button via **View → Customize Toolbar…**. It works in iCloud folders, including synced Desktop and Documents, where the right-click item may not appear. For search results or Recents, open the destination folder first.

<details>
<summary>Watch the Finder workflow (upstream demo in English)</summary>

![Finder creates a text file, NewFile Settings enables Markdown, and Finder creates a Markdown file.](.github/assets/demo.gif)

</details>

## Updates, removal & source

- **Update this fork:** download the DMG from [this repository’s Releases](https://github.com/KamiyaShizumi/newfile/releases). The upstream Homebrew cask is a different distribution.
- **Uninstall:** quit NewFile from the menu bar, disable its Finder extension in System Settings, then move `/Applications/NewFile.app` to the Trash.
- **Developers:** start with the [host app](App), [Finder extension](Extension), or [shared file types and settings](Shared). See the [localization reference](Localization.md) and [upstream build and signing guide](setup.md) for contributor details. A source build is optional.

[Original project by MariusGM](https://github.com/mariusgm/newfile) · [Support the original author](https://github.com/sponsors/mariusgm) · [MIT License](LICENSE), © 2026 Wheel Up Labs.
