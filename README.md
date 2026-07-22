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

## 🔎 Why OpenChord? (SEO Keywords & Features)

Searching for an **open-source chord synth**, **pocket workstation**, or **mobile music sketchpad**? OpenChord provides hardware-level tactile synth features directly inside a Flutter application:

* 84,000+ Nashville Diatonic Chord Voicings (No Wrong Notes!)
* 8-Way Dynamic 360° Joystick Modifier (Maj7, Min, Sus4, Dim, Aug, etc.)
* 10 Synthesizer Patches (SuperSaw, Dreamy Pad, Retro 8-Bit, Harsh Bass, Lofi Keys, etc.)
* 4-Track Layered Multi-Track Looper with Instant Clear
* 4 Synthesized Drum Beats (Pop 120BPM, Lo-Fi 85BPM, HipHop 95BPM, Synthwave 110BPM)
* 13 Performance Modes (Arpeggiator, Strum, Block Chords)
* Low-Pass Resonant Biquad Filter & Ambient Freeverb Reverb
* Anodized Aluminum Hardware UI Simulation in Landscape Mode

---

## 📸 Interface Architecture & Layout

Designed with a skeuomorphic tactile interface that mirrors physical hardware synthesizers:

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

## 📜 License

This project is open-source under the [MIT License](LICENSE). Free for personal and commercial use!
