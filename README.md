# 🎹 OpenChord Workstation - Open-Source Pocket Synthesizer

[![Open Source Love](https://img.shields.io/badge/Open%20Source-%E2%9D%A4-brightgreen?style=for-the-badge)](https://github.com/YOUR_USERNAME/openchord_synth)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen.svg?style=for-the-badge)](.github/CONTRIBUTING.md)
[![Download APK](https://img.shields.io/badge/Download-Android%20APK-green?style=for-the-badge&logo=android)](releases/OpenChord-v1.0.0.apk)

> **OpenChord** is an open-source, pocket-sized hardware synthesizer & workstation clone for mobile devices. Play 84,000+ chord voicings instantly, layer multi-track loops, tweak real-time DSP filters, and trigger drum beats — **with zero music theory required.**

---

## 📥 Direct Download & Installation (Android APK)

No coding or Flutter setup required! You can install the pre-compiled APK directly on your Android phone or tablet:

### 📱 How to Install on Android
1. **Download APK:** Get the latest build directly from the repository:  
   👉 **[Download OpenChord-v1.0.0.apk](releases/OpenChord-v1.0.0.apk)**
2. **Allow Installation:** Open the downloaded `.apk` file on your Android device. If prompted, enable **"Install from Unknown Sources"** or **"Allow from this source"** in your browser/file manager settings.
3. **Launch & Play:** Open **OpenChord** from your home screen and turn your device into landscape mode. Connect headphones or speakers for the best experience!

---

## 🎨 UI Aesthetic & Custom Theme

OpenChord features a unique, original **Studio Obsidian & Cyberpunk Dark** aesthetic designed specifically to deliver a modern, high-tech instrument feel:

* **Chassis:** Matte Dark Obsidian Slate (`#1F2230` to `#090A10`) with a glowing Cyber Teal accent border (`#00F5D4`).
* **Pads:** Dark Titanium Launchpads (`#262938`) with neon Cyber Teal text labels.
* **Press Glow Effect:** Active pads emit a vibrant Cyber Cyan neon glow (`#00E5FF`) on touch.
* **OLED Screen:** Matrix VFD Cyber Cyan display with glowing text and bezel shadows.

---

## 📸 Interface Architecture & Layout

![OpenChord Workstation Screenshot](ss.png)

Designed with a skeuomorphic tactile interface optimized for handheld performance:

```
+-----------------------------------------------------------------------------------------+
|                                  OPENCHORD WORKSTATION                                  |
| +-------------------------------------------------------------------------------------+ |
| | [ ::: Speaker ::: ]    | OLED DISPLAY: READY / Key: C | Oct: 4   | [REC] [LAYERS] [CLEAR]| |
| |                        | Wav: SIN | Inv: Root | Trk: 1         | [BEAT] [KIT] [REVERB] | |
| | [Vol]  [===========]   |                                       -----------------------| |
| | [Filt] [===========]   |                                       [KEY] [OCT] [PRESET][MODE]| |
| |                        |                                                              | |
| |    ( 🕹️ Joystick )     |   [  I  ]     [  II  ]    [  III ]    [  IV ]               | |
| |    8-Way Modifier      |   CMaj        DMin        EMin        FMaj                  | |
| |                        |                                                              | |
| |                        |               [  V  ]     [  VI  ]    [ VII  ]               | |
| |                        |               GMaj        AMin        BDim                   | |
| +-------------------------------------------------------------------------------------+ |
+-----------------------------------------------------------------------------------------+
```

---

## 🔎 Key Features

* **84,000+ Nashville Diatonic Chord Voicings:** Diatonic chord formulas with 12 chromatic keys, 5 octaves, and inversions.
* **8-Way Dynamic 360° Joystick Modifier:** Shift chord qualities in real-time (Maj7, Min, Sus4, Dim, Aug, Sus2, 7th).
* **10 Synthesizer Patches:** SuperSaw Lead, Dreamy Pad, Retro 8-Bit, Harsh Bass, Lofi Keys, Glassy Bell, Chiptune Pluck, Cinematic Brass, Fat Square, Pure Sine.
* **4-Track Multi-Track Overdub Looper:** Layer progressions, arpeggios, and solos across 4 independent tracks.
* **4 Synthesized Drum Beats:** Pop (120 BPM), Lo-Fi (85 BPM), HipHop (95 BPM), Synthwave (110 BPM).
* **13 Performance Modes:** Arpeggiator, Strum, and Block Chords.
* **DSP FX & Filters:** Low-Pass Resonant Biquad Filter slider & Freeverb Ambient Reverb.

---

## 📖 How to Play & Progression Guide

Even if you have never played an instrument before, you can make music in seconds:

### 🎸 Iconic Pop Progression (The 4-Chord Magic)
> **I ➔ V ➔ VI ➔ IV**  
> *(Used in thousands of hit songs like Let It Be, Despacito, Someone Like You)*

### 🌌 Cinematic / Ambient Progression
> **VI ➔ IV ➔ I ➔ V**  
> *(Emotional synthwave and movie soundtrack vibes)*

### 🎷 Jazz / R&B Turnaround
> **II ➔ V ➔ I**  
> *(Smooth, sophisticated chords)*

### 🕹️ Joystick Directions
Hold a chord pad with your right thumb and slide the joystick with your left thumb:
* **Up:** Major 7th (Maj7)
* **Down:** Suspended 4th (Sus4)
* **Left:** Dominant 7th (7)
* **Right:** Minor (Min)
* **Diagonals:** Diminished, Augmented, Sus2, etc.

---

## 🛠️ Developer Setup & Build from Source

If you want to modify the code or contribute:

### Prerequisites
* Flutter SDK (3.19.0 or higher)
* Android Studio / Xcode

### Commands
```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/openchord_synth.git

# Move into directory
cd openchord_synth

# Get Flutter packages
flutter pub get

# Run static analysis
flutter analyze

# Run on connected device or emulator
flutter run
```

---

## 🤝 Contributing

OpenChord is 100% open-source! We welcome PRs, bug reports, and feature ideas. Please see our **[Contributing Guide](.github/CONTRIBUTING.md)** for details.

### 🗺️ Open Issues & Roadmap
- [ ] **MIDI File Export (.mid):** Export looper recordings to standard MIDI files.
- [ ] **SoundFont / SF2 Support:** Load acoustic sampled instrument banks.
- [ ] **BPM Slider:** Adjustable tempo control for drum machine beats.
- [ ] **WebAssembly Support:** Run OpenChord directly in web browsers.

---

## ⚖️ Legal Disclaimer & Non-Affiliation

**OpenChord** is an independent, community-driven open-source software project built from scratch using Flutter and Dart. 

* **No Affiliation:** OpenChord is **NOT** affiliated, associated, authorized, endorsed by, or in any way officially connected with Pocket Audio Inc., HiChord, or any of their subsidiaries or affiliates.
* **Trademarks & Brands:** All product names, logos, and brands mentioned are property of their respective owners. The use of any trade name or trademark is for identification and reference purposes only and does not imply any association with the trademark holder.
* **Independent Codebase:** The entire software codebase, music theory algorithms, DSP synthesis logic, and visual UI themes are 100% original work and contain no proprietary code, firmware, or hardware assets from third parties.

---

## 📜 License

This project is open-source under the [MIT License](LICENSE). Free for personal and commercial use!
