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

  > **macOS 14+ & Windows 10/11** · **120Hz GPU shaders** · **studio spatial audio** · **beat-reactive Ambilight & Dock Halo** · **hover Dynamic Island** · **shared Pro account**
</div>

---

## Demo

<div align="center">

[![GlepPaper 2.0 Demo](https://img.youtube.com/vi/ypJO99uISpc/hqdefault.jpg)](https://youtu.be/ypJO99uISpc)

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

Set a wallpaper for **plugged in** and a separate one for **on battery**. The moment macOS sees a power state change, GlepPaper fires in under 100 ms — no manual action needed. Plug in your charger and your desk wallpaper appears with a **120Hz Metal GPU shader transition** and **studio convolution-reverb transition audio**. Unplug and it switches cleanly to protect your battery.

Supports 4K video loops (MP4/MOV), animated GIFs, static images (PNG/JPG/HEIC/WEBP), YouTube Music desktop aura lighting, a hover-only MacBook Notch Dynamic Island, and 60fps GPU snowfall.

---

## Performance

| Metric | Value | Notes |
|---|---|---|
| ⚡ Detection latency | **< 100 ms** | IOKit callback fires instantly on hardware event |
| 🧠 Memory footprint | **~14 MB** | Idle, no video playing |
| ⚙️ CPU usage | **~0%** idle · **< 1%** on event | Measured on M-series chip |
| 🚀 Startup time | **< 0.3 s** | From launch to menu bar ready |
| 🎬 Supported formats | **7** | MP4 · MOV · GIF · PNG · JPG · HEIC · WEBP |
| 🎨 Transition engine | **120Hz Metal GPU** | 6 custom MSL shaders (`CADisplayLink` + live video) |
| 🔊 Spatial audio | **12 studio cues** | Convolution hall reverb AAC cues + `PowerChime` sync |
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

## Features (v2.0)

- **Instant Power Detection** — detects plug/unplug in under 100 ms, even while menu bar is open
- **6 Optical 120Hz Metal GPU Shaders** — **Glass Shockwave**, **Siri Liquid Aura**, **Dimensional Warp**, **Eclipse Portal**, **Chromatic Prism Veil**, and **Zero-G Liquid Ripple** (plus Classic Instant), adapting dynamically to your wallpaper palette while live 4K video keeps playing
- **Studio Spatial Transition Audio** — 12 custom hall-reverb stereo `.m4a` cues (distinct plugged/unplugged sound per effect) with automatic macOS `PowerChime` suppression
- **YouTube Music / Media Reactive Desktop Aura** — reads currently playing tracks across Safari, Chrome, Brave, Arc, Edge, Spotify, or Apple Music and illuminates all wallpaper edges + a gentle spectrum above the Dock in album colors
- **Hover-Only MacBook Notch Dynamic Island** — 100% invisible with zero click interference until your cursor touches the hardware notch, then smoothly expands to show album art, track info, animated visualizer bars, SF Symbol power/clock pill, and playback controls
- **GPU Particle Snowfall** — optional 3-depth desktop snowfall (Light / Medium / Heavy) with automatic pause on battery
- **Desktop & Notch Clock Widget** — frosted HUD clock with 6 screen presets, Notch mode, and Custom Drag & Save positioning
- **Compact Vertical Settings UI** — sleek translucent macOS preference window (`TR`, `EN`, `DE`, `ES`, `FR`)
- **Three Battery Modes** — same as plugged-in · macOS default wallpaper · custom file
- **3-Day Free Pro Trial** — starter plan is free forever for photo wallpapers; Pro unlocks live videos, Metal effects, Notch controls, music aura, snowfall, and desktop clock via [gleppaper.tunazpxv.com](https://gleppaper.tunazpxv.com/)

> 💡 **Battery tip:** a static image in battery mode saves the most power.

---

## Privacy & Account Sync

GlepPaper connects only to [gleppaper.tunazpxv.com](https://gleppaper.tunazpxv.com/) to sign in / sync your Pro entitlement and GitHub Releases for app updates. Everything else—power events, wallpapers, shaders, and media aura—runs locally on your Mac.

---

## Installation

### macOS (Apple Silicon, macOS 14+)
1. Go to [Releases (v2.0)](https://github.com/TunaZpxv/GlepPaper/releases/latest) and download **`GlepPaper-2.0.dmg`**
2. Open the Retina installer and drag **GlepPaper** to **Applications**
3. **First launch (Gatekeeper):** Double-click GlepPaper → if macOS says *"Not Opened"*, click **Done / OK** → open **System Settings → Privacy & Security** → click **Open Anyway** (only needed once)

### Windows 10 / 11 (64-bit, Desktop PC & Laptop)
1. Go to [Releases (v2.0)](https://github.com/TunaZpxv/GlepPaper/releases/latest) and download **`GlepPaper-2.0-Windows.exe`**
2. Double-click to run — standalone single-file app with Tray icon, shared Pro login, WASAPI beat-reactive Ambilight + Taskbar Halo, laptop charger switching, fullscreen game video pause, and automatic GitHub updates.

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

**Official Website & Pro Trial:** [gleppaper.tunazpxv.com](https://gleppaper.tunazpxv.com/)

**Account & Billing Portal:** [gleppaper.tunazpxv.com/hesap/](https://gleppaper.tunazpxv.com/hesap/)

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
