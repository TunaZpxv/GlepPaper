<div align="center">
  <img src="assets/logo.png" width="128" alt="GlepPaper — macOS wallpaper switcher" /><br><br>

  <h1>GlepPaper</h1>

  <p><strong>Your wallpaper knows when you're plugged in.</strong><br>
  A lightweight macOS menu bar app that automatically switches your wallpaper<br>
  the instant your power state changes — with a cinematic fade transition.</p>

  <a href="https://github.com/TunaZpxv/GlepPaper/releases/latest">
    <img src="https://img.shields.io/github/v/release/TunaZpxv/GlepPaper?style=flat-square&color=3fb950&label=latest+release" alt="Latest Release">
  </a>
  <a href="https://github.com/TunaZpxv/GlepPaper/stargazers">
    <img src="https://img.shields.io/github/stars/TunaZpxv/GlepPaper?style=flat-square&color=3fb950" alt="Stars">
  </a>
  <img src="https://img.shields.io/badge/macOS-14%2B-3fb950?style=flat-square" alt="macOS 14+">
  <img src="https://img.shields.io/badge/Swift-5-3fb950?style=flat-square&logo=swift&logoColor=white" alt="Swift 5">
  <img src="https://img.shields.io/badge/arch-Apple%20Silicon%20%7C%20Intel-3fb950?style=flat-square" alt="Architecture">
  <img src="https://img.shields.io/badge/size-%3C%201%20MB-3fb950?style=flat-square" alt="App Size">

  <br><br>

  > **macOS menu bar app** · **120Hz Metal GPU shaders** · **spatial transition audio** · **desktop clock widget** · **Swift**
</div>

---

## Demo

<div align="center">

[![GlepPaper v1.2 Demo](https://img.youtube.com/vi/ypJO99uISpc/hqdefault.jpg)](https://youtu.be/ypJO99uISpc)

<a href="https://www.youtube.com/@Tuna-zpxv">
  <img src="https://img.shields.io/badge/YouTube-Subscribe-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="YouTube Channel">
</a>

</div>

---

## Screenshots

<div align="center">
  <img src="assets/settings.png" width="380" alt="Settings — configure wallpapers for each power state" />
  &nbsp;
  <img src="assets/menu-on.png"  width="220" alt="Menu — Plugged In state" />
  &nbsp;
  <img src="assets/menu-off.png" width="220" alt="Menu — On Battery state" />
  <br>
  <sub>Settings window · Menu when plugged in · Menu on battery</sub>
</div>

---

## What it does

Set a wallpaper for **plugged in** and a separate one for **on battery**. The moment macOS sees a power state change, GlepPaper fires in under 100 ms — no manual action needed. Plug in your charger and your desk wallpaper appears with a **120Hz Metal GPU shader transition** and **PS5 / Sci-Fi spatial reverb audio**. Unplug and it switches back.

Supports 4K video loops (MP4/MOV), animated GIFs, and static images (PNG/JPG/HEIC/WEBP).

---

## Performance

| Metric | Value | Notes |
|---|---|---|
| ⚡ Detection latency | **< 100 ms** | IOKit callback fires instantly on hardware event |
| 🧠 Memory footprint | **~12 MB** | Idle, no video playing |
| ⚙️ CPU usage | **~0%** idle · **< 1%** on event | Measured on M-series chip |
| 🚀 Startup time | **< 0.3 s** | From launch to menu bar ready |
| 📦 App bundle size | **< 1 MB** | Compiled binary only |
| 🎬 Supported formats | **7** | MP4 · MOV · GIF · PNG · JPG · HEIC · WEBP |
| 🎨 Transition engine | **120Hz Metal GPU** | Custom MSL shaders (`CADisplayLink` + live video) |
| 🔊 Spatial audio | **6 stereo cues** | Hall-reverb AAC cues + `PowerChime` control |
| 🖥️ macOS requirement | **14 Sonoma+** | Apple Silicon (arm64) |

---

## How detection works

```
Power change detected
    │
    ├─ IOKit  IOPSNotificationCreateRunLoopSource   ~15 ms  ← hardware event
    │             └─ burst poll ×10 @ 100 ms                ← confirms fast
    │
    └─ Steady Timer every 1 s (fallback)                    ← edge cases

Both sources run on .common RunLoop mode
→ fire even while the menu is open
```

---

## Features (v1.2)

- **Instant** — detects plug/unplug in < 100 ms, works while the menu is open
- **120Hz Metal GPU Shaders** — **Glass Shockwave**, **Siri Liquid Aura**, and **Dimensional Warp** (plus Instant), adapting to your wallpaper's palette while live 4K video keeps playing
- **Transition Speed** — choose **Fast** (`0.52s`), **Normal** (`0.85s`), or **Cinematic** (`1.28s`)
- **Spatial Transition Audio** — PS5 / Sci-Fi stereo hall-reverb cues per transition, automatically muting macOS's native `PowerChime` when enabled
- **Desktop Clock & Battery Widget** — frosted overlay behind desktop icons with 6 presets + **Custom (Drag & Save)** positioning
- **X-Dim Settings UI** — sleek dark Settings window with live **Preview**
- **Any media** — video (MP4/MOV loop), animated GIF, static image (PNG/JPG/HEIC/WEBP)
- **Three battery modes** — same as plugged-in · macOS default wallpaper · custom file
- **Auto-update** — checks for new releases on startup, updates in-app
- **Launch at login & Zero footprint** — single toggle, no Dock icon, pure menu bar
- **Lock screen aware & Bilingual** — pauses video on lock, English & Turkish at runtime

> 💡 **Battery tip:** a static image in battery mode saves the most power.

---

## Privacy

GlepPaper makes no network connections except to check for updates from GitHub. No data is collected. Everything runs locally on your Mac.

---

## Installation

### Download (recommended)

1. Go to [Releases](https://github.com/TunaZpxv/GlepPaper/releases/latest)
2. Download `GlepPaper-1.2.dmg`
3. Open the DMG and drag GlepPaper to Applications
4. Right-click → Open (first launch only, to bypass Gatekeeper)

### Verify the download

```bash
shasum -a 256 GlepPaper-1.2.dmg
```

---

## Usage

1. Click the **leaf icon** in the menu bar
2. Open **Settings** (⌘,)
3. Set a wallpaper for **When Plugged In** — choose any video, GIF, or image
4. Set the **Battery** mode — same file, macOS default, or a different file
5. Click **Save**

From now on GlepPaper handles everything automatically.

---

## Website

**Project page:** [tunazpxv.com/gleppaper](https://tunazpxv.com/gleppaper/)

---
## Support

If GlepPaper saves you a little joy every day ☕

<a href="https://buymeacoffee.com/tunazpxv">
  <img src="https://img.shields.io/badge/Buy%20me%20a%20coffee-%E2%98%95-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black" alt="Buy Me A Coffee">
</a>

---

## Contact

<div align="center">
  <table>
    <tr>
      <td><a href="mailto:tunazpxv@gmail.com"><img src="mail-logo.png" width="28" height="28" alt="Contact"></a></td>
      <td><b>tunazpxv@gmail.com</b></td>
    </tr>
  </table>
</div>

---

<div align="center">
  Made with ♥ by <a href="https://github.com/TunaZpxv">TunaZpxv</a>
  <br><br>
  <sub>macOS wallpaper switcher · menu bar utility · power state detection · Swift</sub>
</div>
