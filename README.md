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

  > **macOS menu bar app** · **automatic wallpaper switching** · **power state detection** · **fade transition** · **Swift**
</div>

---

## Demo

<div align="center">

[![GlepPaper Video](https://img.youtube.com/vi/EIQHC2-jHkY/hqdefault.jpg)](https://www.youtube.com/watch?v=EIQHC2-jHkY)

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

Set a wallpaper for **plugged in** and a separate one for **on battery**. The moment macOS sees a power state change, GlepPaper fires in under 100 ms — no manual action needed. Plug in your charger and your desk wallpaper appears. Unplug and it switches back. Transitions use a smooth fade to black so the swap never feels abrupt.

Supports video loops (MP4/MOV), animated GIFs, and static images (PNG/JPG/HEIC/WEBP).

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
| 📝 Swift source | **~800 lines** | Zero dependencies |
| 🖥️ macOS requirement | **14 Sonoma+** | arm64 + x86_64 |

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

## Features

- **Instant** — detects plug/unplug in < 100 ms, works while the menu is open
- **Any media** — video (MP4/MOV loop), animated GIF, static image (PNG/JPG/HEIC/WEBP)
- **Cinematic fade** — full-screen overlay fades to black and back in both directions
- **Three battery modes** — same as plugged-in · macOS default wallpaper · custom file
- **Auto-update** — checks for new releases on startup, notifies you in-app
- **Launch at login** — single toggle, no manual plist editing
- **Zero footprint** — no Dock icon, no background agents, pure menu bar
- **Lock screen aware** — pauses video on screen lock, resumes on unlock
- **Bilingual** — English and Turkish, switchable at runtime

> 💡 **Battery tip:** a static image in battery mode saves the most power.

---

## Privacy

GlepPaper makes no network connections except to check for updates from GitHub. No data is collected. Everything runs locally on your Mac.

---

## Installation

### Download (recommended)

1. Go to [Releases](https://github.com/TunaZpxv/GlepPaper/releases/latest)
2. Download `GlepPaper-1.0.dmg`
3. Open the DMG and drag GlepPaper to Applications
4. Right-click → Open (first launch only, to bypass Gatekeeper)

### Verify the download

```bash
shasum -a 256 GlepPaper-1.0.dmg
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

**Project page:** [![tunazpxv.com/gleppaper](https://tunazpxv.com/assets/favicon-32.png)](https://tunazpxv.com/gleppaper/) [tunazpxv.com/gleppaper](https://tunazpxv.com/gleppaper/)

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
