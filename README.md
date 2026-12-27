<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/artcraft-apps-banner-dark.png">
    <img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/artcraft-apps-banner.png" alt="ArtCraft Apps: thirteen studios, one server" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/junkerderprovinz/artcraft-apps/actions/workflows/build.yml"><img src="https://img.shields.io/github/actions/workflow/status/junkerderprovinz/artcraft-apps/build.yml?branch=main&label=Build&style=for-the-badge&logo=githubactions&logoColor=white" alt="Build" height="36"></a>&nbsp;
  <a href="https://github.com/junkerderprovinz/artcraft-apps/actions/workflows/lint.yml"><img src="https://img.shields.io/github/actions/workflow/status/junkerderprovinz/artcraft-apps/lint.yml?branch=main&label=Lint&style=for-the-badge&logo=githubactions&logoColor=white" alt="Lint" height="36"></a>&nbsp;
  <a href="#4-the-apps"><img src="https://img.shields.io/badge/Images-13-1d99f3?style=for-the-badge&logo=docker&logoColor=white" alt="Images: 13" height="36"></a>&nbsp;
  <a href="https://github.com/junkerderprovinz?tab=packages&repo_name=artcraft-apps"><img src="https://img.shields.io/badge/Arch-amd64%20%7C%20arm64-success?style=for-the-badge&logo=linux&logoColor=white" alt="Arch" height="36"></a>&nbsp;
  <a href="https://github.com/storytold"><img src="https://img.shields.io/badge/Apps-ArtCraft-2f7bf5?style=for-the-badge&logoColor=white" alt="ArtCraft" height="36"></a>&nbsp;
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-AGPL--3.0-blue?style=for-the-badge&logo=gnu&logoColor=white" alt="License: AGPL-3.0" height="36"></a>
</p>

<p align="center">
<b>The ArtCraft apps, in your browser.</b> Photo, video, vector, layout, CAD, audio and office work from any device. No VNC client, no local install.<br>
Each of the thirteen <a href="https://github.com/storytold">ArtCraft</a> apps gets its own container: the real Linux build runs on your server and
<a href="https://github.com/selkies-project/selkies">Selkies</a> streams it to the browser as video, so a brush stroke or a scrub through the timeline stays smooth.
</p>

<br>

<p><a id="table-of-contents" href="#table-of-contents"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/table-of-contents-dark.svg"><img src=".github/assets/sections/table-of-contents.svg" alt="Table of Contents" width="100%"></picture></a></p>

1. [Download](#1-download)
2. [Support](#2-support)
3. [What it does](#3-what-it-does)
4. [The apps](#4-the-apps)
5. [Getting started](#5-getting-started)
6. [How AI is used here](#6-how-ai-is-used-here)

<br>

<p><a id="1-download" href="#1-download"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/1-download-dark.svg"><img src=".github/assets/sections/1-download.svg" alt="1. Download" width="100%"></picture></a></p>

<!-- download-buttons: written by scripts/gen_download_buttons.py -->
<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/group-server-dark.svg"><img src=".github/assets/sections/group-server.svg" alt="Server" width="100%"></picture>
</p>
<p align="center">
  <a href="https://ca.unraid.net/apps?q=craft"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(-23.082,-20.153,888.064,285.606))" alt="Install from Unraid&#x27;s Community Applications" width="168.773" height="54.278"></a>
  <a href="https://mos-official.net/apps.html?search=Craft"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(890.918,-20.153,888.064,285.606))" alt="Install from the MOS Hub" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/zimaos-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(1804.918,-20.153,888.064,285.606))" alt="Install from the ZimaOS and CasaOS store" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/umbrel-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(2718.918,-20.153,888.064,285.606))" alt="Install from the umbrelOS community app store" width="168.773" height="54.278"></a>
  <br>
  <a href="https://github.com/junkerderprovinz/truenas-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(3632.918,-20.153,888.064,285.606))" alt="Install on TrueNAS with a ready-made YAML file" width="168.773" height="54.278"></a>
  <a href="#synology"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(4546.918,-20.153,888.064,285.606))" alt="Run it on a Synology NAS" width="168.773" height="54.278"></a>
  <a href="#qnap"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(5460.918,-20.153,888.064,285.606))" alt="Run it on a QNAP NAS" width="168.773" height="54.278"></a>
  <a href="#ugreen"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(6374.918,-20.153,888.064,285.606))" alt="Run it on a UGREEN NAS" width="168.773" height="54.278"></a>
  <br>
  <a href="https://github.com/junkerderprovinz/artcraft-apps/tree/main/compose"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(7288.918,-20.153,888.064,285.606))" alt="Download the docker-compose file" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/artcraft-apps/releases/latest"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(8202.918,-20.153,888.064,285.606))" alt="Download the source archive" width="168.773" height="54.278"></a>
</p>
<!-- /download-buttons -->

<br>

<p><a id="2-support" href="#2-support"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/2-support-dark.svg"><img src=".github/assets/sections/2-support.svg" alt="2. Support" width="100%"></picture></a></p>

<p align="center">
A one-knight job: I build it, keep it running, work through the issues and add what people ask for, until nothing is missing. It is free, with no accounts, no telemetry, no ads and no paid tier. No asterisk anywhere. Nothing readable ever leaves your own walls. Forged on evenings and weekends, with heart and stubbornness.
</p>

<p align="center">
If it has earned a place on your server or computer, toss a coin to your knight: it helps cover the costs and keeps the project alive. It also makes this knight's heart beat a little faster. Three ways below, whichever suits you.
</p>

<!-- give-buttons: written by scripts/gen_download_buttons.py -->
<p align="center">
  <a href="https://buymeacoffee.com/junkerderprovinz"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(9116.918,-20.153,888.064,285.606))" alt="Buy me a coffee" width="168.773" height="54.278"></a>
  <a href="https://www.paypal.com/donate/?hosted_button_id=76FVV52TKXTUS"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(10030.918,-20.153,888.064,285.606))" alt="PayPal" width="168.773" height="54.278"></a>
  <a href="https://junkerderprovinz.github.io/junkerderprovinz/"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/download-buttons/buttons.svg?v=07f8d032ef98#svgView(viewBox(10944.918,-20.153,888.064,285.606))" alt="Donate with crypto" width="168.773" height="54.278"></a>
</p>
<!-- /give-buttons -->

<br>

<p><a id="3-what-it-does" href="#3-what-it-does"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/3-what-it-does-dark.svg"><img src=".github/assets/sections/3-what-it-does.svg" alt="3. What it does" width="100%"></picture></a></p>

- **One image per app.** PhotoCraft, FilmCraft, WordCraft and the rest each come as their own image and their own Unraid template, so you install the three you use and skip the other ten. Every image is built for amd64 and arm64.
- **The official release packages.** Each image installs the app's `.deb` from its GitHub release and checks it against the release's `SHA256SUMS.txt` first.
- **Updates on their own.** The apps get new releases almost daily, and the container fetches each one by itself, so you never wait for a new image. See [Updates](#updates).
- **Selkies on Wayland.** The apps are Wayland programs, so the session runs on the Selkies base's Wayland compositor instead of an X server. The window fills the browser, and the app's own title bar is the only one.
- **Files on your array.** `/storage` (all shares by default) shows up in the open and save dialogs, which come from the desktop portal and work like on any Linux desktop. Settings and workspaces stay in `/config`.
- **Back after a close.** Quitting the app brings it straight back instead of leaving an empty desktop.
- **Sound in the browser.** SoundCraft, FilmCraft, EffectCraft and DeckCraft play through PulseAudio, which Selkies streams along with the picture.

The apps draw with Mesa's software renderer, which is plenty for documents and drawings and slower for big images and long video timelines. A passed-through Nvidia GPU takes over the video encoding of the stream (NVENC), but the apps themselves stay on the software renderer: their Vulkan path cannot present through the nested compositor yet. On the first start without a GPU, PhotoCraft asks once whether to keep using the CPU; pick **Keep Using CPU** and it remembers.

<br>

<p><a id="4-the-apps" href="#4-the-apps"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/4-the-apps-dark.svg"><img src=".github/assets/sections/4-the-apps.svg" alt="4. The apps" width="100%"></picture></a></p>

Every app has its own image, `junkerderprovinz/<app>`, mirrored at `ghcr.io/junkerderprovinz/<app>`, and its own compose file in [compose/](compose). Each card links the app's upstream repository, and the screenshot below it shows the app at work in a test container.

<img src=".github/assets/readme-icons/cadcraft.png" width="84" align="left" alt="CADCraft">
<a href="https://github.com/storytold/cadcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/cadcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### CADCraft
Computer-aided design and drafting: 2D drawings with layers, blocks, hatches and dimensions, and DXF and DWG files.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/cadcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/cadcraft-light.png" alt="CADCraft with a furnished apartment plan, its room schedule, and the layer and property panels on the right" width="100%"></picture><br>
  CADCraft shows a furnished apartment plan with its room schedule and the layer and property panels.
</p>

</details>

<img src=".github/assets/readme-icons/deckcraft.png" width="84" align="left" alt="DeckCraft">
<a href="https://github.com/storytold/deckcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/deckcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### DeckCraft
Presentations and slide shows that open and save PowerPoint decks.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/deckcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/deckcraft-light.png" alt="DeckCraft in dark mode with a deck about the northern lights and a chart slide open for editing" width="100%"></picture><br>
  DeckCraft has a deck about the northern lights open, with a chart slide ready for editing.
</p>

</details>

<img src=".github/assets/readme-icons/designcraft.png" width="84" align="left" alt="DesignCraft">
<a href="https://github.com/storytold/designcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/designcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### DesignCraft
Page layout and publishing for print and PDF.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/designcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/designcraft-light.png" alt="DesignCraft with a magazine spread open, a sunset picture selected, and the pages and layers on the right" width="100%"></picture><br>
  DesignCraft lays out a magazine spread, with the pages and layers on the right.
</p>

</details>

<img src=".github/assets/readme-icons/effectcraft.png" width="84" align="left" alt="EffectCraft">
<a href="https://github.com/storytold/effectcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/effectcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### EffectCraft
Motion graphics and compositing: compositions, keyframes and effects.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/effectcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/effectcraft-light.png" alt="EffectCraft with an animated title in the composition view and its keyframes in the timeline" width="100%"></picture><br>
  EffectCraft animates a title, with its keyframes in the timeline.
</p>

</details>

<img src=".github/assets/readme-icons/figcraft.png" width="84" align="left" alt="FigCraft">
<a href="https://github.com/storytold/figcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/figcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### FigCraft
Interface design and prototyping: frames, auto layout, components and prototypes.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/figcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/figcraft-light.png" alt="FigCraft with three screens of a hiking app side by side, the middle one selected" width="100%"></picture><br>
  FigCraft holds three screens of a hiking app side by side.
</p>

</details>

<img src=".github/assets/readme-icons/filmcraft.png" width="84" align="left" alt="FilmCraft">
<a href="https://github.com/storytold/filmcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/filmcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### FilmCraft
A nonlinear video editor with a timeline, effect controls, captions and export.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/filmcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/filmcraft-light.png" alt="FilmCraft with a desert clip in the program monitor, its effect controls, the footage bin and a timeline of six clips" width="100%"></picture><br>
  FilmCraft edits a desert clip, with its effect controls, the footage bin and a timeline of six clips.
</p>

</details>

<img src=".github/assets/readme-icons/gridcraft.png" width="84" align="left" alt="GridCraft">
<a href="https://github.com/storytold/gridcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/gridcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### GridCraft
A spreadsheet with formulas, charts and Excel workbooks.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/gridcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/gridcraft-light.png" alt="GridCraft with a sales dashboard of one table and three charts" width="100%"></picture><br>
  GridCraft shows a sales dashboard with one table and three charts.
</p>

</details>

<img src=".github/assets/readme-icons/lightcraft.png" width="84" align="left" alt="LightCraft">
<a href="https://github.com/storytold/lightcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/lightcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### LightCraft
A photo library and non-destructive raw developer.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/lightcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/lightcraft-light.png" alt="LightCraft with a lavender field at sunset, the albums on the left and the light sliders on the right" width="100%"></picture><br>
  LightCraft has a lavender field at sunset open, with albums on the left and light sliders on the right.
</p>

</details>

<img src=".github/assets/readme-icons/pdfcraft.png" width="84" align="left" alt="PdfCraft">
<a href="https://github.com/storytold/pdfcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/pdfcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### PdfCraft
A PDF reader and editor: annotate, fill and sign forms, organise pages, redact and run OCR.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/pdfcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/pdfcraft-light.png" alt="PdfCraft with a walking guide open, highlighted lines on the page and four comments beside it" width="100%"></picture><br>
  PdfCraft has a walking guide open, with highlighted lines and four comments beside the page.
</p>

</details>

<img src=".github/assets/readme-icons/photocraft.png" width="84" align="left" alt="PhotoCraft">
<a href="https://github.com/storytold/photocraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/photocraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### PhotoCraft
A layered photo editor that opens PSD, Krita, OpenRaster and Affinity files.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/photocraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/photocraft-light.png" alt="PhotoCraft with a poster built on Hokusai&#x27;s Great Wave, its layers and a curves adjustment" width="100%"></picture><br>
  PhotoCraft edits a poster built on Hokusai's Great Wave, with its layers and a curves adjustment.
</p>

</details>

<img src=".github/assets/readme-icons/soundcraft.png" width="84" align="left" alt="SoundCraft">
<a href="https://github.com/storytold/soundcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/soundcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### SoundCraft
Multitrack audio recording, editing and mixing.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/soundcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/soundcraft-light.png" alt="SoundCraft with the demo song open: colourful tracks for drums, bass, pad, keys and lead" width="100%"></picture><br>
  SoundCraft has the demo song open, with colourful tracks for drums, bass, pad, keys and lead.
</p>

</details>

<img src=".github/assets/readme-icons/vectorcraft.png" width="84" align="left" alt="VectorCraft">
<a href="https://github.com/storytold/vectorcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/vectorcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### VectorCraft
Vector illustration with paths, type and SVG and PDF in and out.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/vectorcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/vectorcraft-light.png" alt="VectorCraft with a neon sunset poster, the sun selected and its settings on the right" width="100%"></picture><br>
  VectorCraft draws a neon sunset poster, with the settings of the selected sun on the right.
</p>

</details>

<img src=".github/assets/readme-icons/wordcraft.png" width="84" align="left" alt="WordCraft">
<a href="https://github.com/storytold/wordcraft"><img src="https://img.shields.io/badge/Upstream-393939?style=for-the-badge&logo=github&logoColor=white" align="right" alt="Upstream repository"></a>
<a href="compose/wordcraft.yaml"><img src="https://img.shields.io/badge/Docker%20compose-1d63ed?style=for-the-badge&logo=docker&logoColor=white" align="right" alt="Docker compose file"></a>

### WordCraft
A word processor that opens and saves Word documents.

<br clear="all">

<details><summary>Screenshot</summary>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/wordcraft.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/artcraft-apps/main/.github/assets/screenshots/wordcraft-light.png" alt="WordCraft in dark mode with a studio handbook and its headings in the navigation pane" width="100%"></picture><br>
  WordCraft has a studio handbook open, with its headings in the navigation pane.
</p>

</details>

<br>

<p><a id="5-getting-started" href="#5-getting-started"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/5-getting-started-dark.svg"><img src=".github/assets/sections/5-getting-started.svg" alt="5. Getting started" width="100%"></picture></a></p>

On Unraid, search Community Applications for the app you want, PhotoCraft for example. Map the folder with your files to `/storage` (the template uses `/mnt/user`, which reaches all shares), then open the WebUI on the HTTPS port, `3001` by default. Each app is its own template, so two apps on one server need two different ports.

Without Unraid:

```bash
docker run -d --name photocraft --shm-size=1gb \
  -p 3001:3001 \
  -e PUID=99 -e PGID=100 \
  -v /path/to/appdata/photocraft:/config \
  -v /path/to/your/files:/storage \
  junkerderprovinz/photocraft:latest
```

Swap `photocraft` for any app from the list above. Open `https://<server-ip>:3001/` and accept the self-signed certificate once. In the open and save dialogs, pick `/storage` from the side bar.

> [!NOTE]
> The WebUI has no login by default, for use on a trusted network. Never expose it to the internet directly: put it behind a VPN or a reverse proxy with authentication, or set `CUSTOM_USER` and `PASSWORD` to turn on the built-in login.

### Updates

At every start and then every six hours, the container asks GitHub for the app's newest stable release. A newer one is downloaded to `/config/.local/share/craft-updates`, checked against the release's `SHA256SUMS.txt` and started the next time the app opens, so nothing closes while you work. Quitting the app from its menu starts the new version right away. The version before stays on disk until the one after next arrives.

Set `AUTO_UPDATE` to `false` to keep the version that came with the image. The image itself is rebuilt every week with the newest release, and once it is as new as the download, the image's copy takes over again.

### Image tags

| Tag | What it is |
| --- | --- |
| `latest` | The newest release of this repository. |
| `0.14.0` | The app version, moved to the newest release that ships it. |
| `0.14.0-r1.1.0` | The app version inside one release of this repository, fixed. |
| `edge` | The tip of `main`. |

### Other Docker hosts

[compose/](compose) has one file per app for any Linux server with Docker. Put the one you want in a folder of its own, point the folders under `volumes` at your files and start it with `docker compose up -d`. The folders are created next to the file.

- **Synology:** see [Synology](#synology) below.
- **QNAP:** see [QNAP](#qnap) below.
- **UGREEN:** see [UGREEN](#ugreen) below.
- **Proxmox:** run it in a VM or an LXC container that has Docker.
- **MOS:** install the app you want from the [MOS Hub](https://mos-official.net/apps.html?search=Craft).
- **ZimaOS and CasaOS:** add the [community store](https://github.com/junkerderprovinz/zimaos-apps#install) and install the app you want from it.
- **umbrelOS:** add the [community app store](https://github.com/junkerderprovinz/umbrel-apps#install) and install the app you want from it.

### Synology

In Container Manager (DSM 7.2 or newer), open **Project** and click **Create**. Pick a folder for the app and upload its file from [compose/](compose). Container Manager does not create missing folders, so create the ones the file names under `volumes` in File Station first.

### QNAP

In Container Station, open **Applications** and click **Create**. Paste its file from [compose/](compose) and point the folders under `volumes` at a share, for example `/share/Container/<app>`.

### UGREEN

In the Docker app of UGOS Pro, open **Project** and click **Create**. Pick a folder for the app and paste its file from [compose/](compose).

<sub>The Synology logo is a trademark of Synology Inc. and the QNAP logo a trademark of QNAP Systems, Inc., both registered in Taiwan and other regions.</sub>

<br>

<p><a id="6-how-ai-is-used-here" href="#6-how-ai-is-used-here"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/6-how-ai-is-used-here-dark.svg"><img src=".github/assets/sections/6-how-ai-is-used-here.svg" alt="6. How AI is used here" width="100%"></picture></a></p>

One knight builds this, and AI is one of the tools I work with, the same way I work with an editor or a compiler. It helps me write code and documentation and it checks my work, and that saves me a good many evenings. It does not make the decisions, though. I read and understand everything before it ships, and if something here breaks, that is on me and not on the tool.

You do not have to take my word for it. The code is open and every release note is written by hand. The issue tracker shows how problems actually get handled, including the ones I got wrong the first time. If you find something that is not right, open an issue and I will look at it.

<br>

Questions, bugs, ideas or feature requests? Please [open a GitHub issue](https://github.com/junkerderprovinz/artcraft-apps/issues). Bugs in an app itself belong to the ArtCraft project; the app's upstream link above leads to its tracker.

<br>

<sub>The packaging in this repository is AGPL-3.0. The ArtCraft apps are Apache-2.0 and MIT, by Storyteller and the ArtCraft contributors, and this project is not affiliated with or endorsed by them. Every bundled component and its licence is listed in <a href="NOTICE">NOTICE</a>.</sub>
