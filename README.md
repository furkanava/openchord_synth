# 🎹 HiChord Mobile - Pocket Synthesizer & Chord Workstation

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen.svg?style=for-the-badge)](.github/CONTRIBUTING.md)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20macOS-blue?style=for-the-badge)](https://flutter.dev)

> **"Play any chord. Instantly. Sound incredible with zero music theory."**  
> HiChord Mobile is a full-featured, open-source mobile adaptation of the popular **HiChord** hardware synthesizer, built with Flutter and powered by C++ audio synthesis.

---

## 📸 Interface & Layout (Skeuomorphic Hardware UI)

Designed with skeuomorphic principles to recreate the look, feel, and tactile feedback of an anodized aluminum hardware instrument:

```
+-----------------------------------------------------------------------------------------+
|                                    HICHORD MOBILE                                       |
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

* **Landscape Ergonomics:** Optimized for two-thumb handheld play.
* **Aluminum Finish & OLED Display:** Crisp studio OLED status display and 3D tactile chord pads.

---

## 🔥 Key Features

### 🎼 1. Nashville Number System & 84,000+ Voicings
* **7 Degree Chord Pads (I - VII):** Diatonic chords automatically calculated based on the selected musical key. Zero wrong notes guaranteed.
* **12 Keys & 5 Octaves:** Full chromatic key switching (C, C#, D, D#...) and octave range adjustments.
* **Inversions:** Instant switching between Root, 1st Inversion, and 2nd Inversion.

### 🕹️ 2. 8-Way Dynamic Joystick Modifier
Manipulate chord voicings in real-time by moving the joystick while holding any chord pad:
* ⬆️ **Up:** Major 7th (Maj7) / Bright & shimmering
* ⬇️ **Down:** Suspended (Sus4) / Cinematic floating tension
* ⬅️ **Left:** Dominant 7th (7) / Blues & Funk vibes
* ➡️ **Right:** Minor (Min) / Dark & emotional tone
* ↖️ ↗️ ↙️ ↘️ **Diagonals:** Diminished, Augmented, Sus2, and minor 7th variations.

### 🎹 3. 10 Professional Synthesizer Presets
C++ powered real-time synthesis patches using [SoLoud](https://solhsa.com/soloud/):
1. **Pure Sine:** Clean, smooth sine synthesizer.
2. **Retro 8-Bit:** Chiptune retro gaming sounds.
3. **SuperSaw Lead:** Thick, rich detuned saw lead.
4. **Dreamy Pad:** Atmospheric ambient pad texture.
5. **Harsh Bass:** Deep, aggressive bass synth.
6. **Fat Square:** Warm, vintage square wave oscillator.
7. **Glassy Bell:** Shimmering crystal bell tones.
8. **Chiptune Pluck:** Fast, punchy 8-bit pluck.
9. **Cinematic Brass:** Majestic synth brass ensemble.
10. **Lofi Keys:** Warm, nostalgic keys with subtle detune.

### 🎛️ 4. 13 Play Modes (Arpeggiator & Strum)
* **CHORD Mode:** Simultaneous block chord playback.
* **ARPEGGIATOR Mode:** Sequential rhythmic note cascading (*Stranger Things* synthwave style).
* **STRUM Mode:** 50ms staggered note triggers imitating guitar strumming.

### 🥁 5. 4 Built-In Drum Machines / Beat Loops
Seamless, gapless synthesized drum backing tracks:
* 🎵 **POP (120 BPM):** Driving 4/4 pop beat.
* ☕ **LO-FI (85 BPM):** Relaxed, vinyl-crackle lo-fi hip-hop loop.
* 🎧 **HIPHOP (95 BPM):** Classic boom-bap rhythm.
* ⚡ **SYNTHWAVE (110 BPM):** Energetic 80s four-on-the-floor dance beat.

### 🎚️ 6. 4-Track Multi-Track Looper
* **Layered Overdubbing:** Record chord progressions (Track 1), then layer lead arpeggios or solos on top (Tracks 2, 3, and 4).
* **Track Management:** Select and clear individual tracks on the fly.

### 🌊 7. DSP Effects & Filters
* **Freeverb Reverb:** Studio-grade ambient hall reverb.
* **Low-Pass Filter Slider:** Real-time Biquad Resonant Low-Pass Filter frequency manipulation.
* **ADSR Release Envelope:** Smooth 400ms volume fade-out upon releasing chord pads.

---

## 📖 Quick Start & Progression Formulas

Play 80% of popular songs with no prior music theory:

### 🎸 Pop Progression (The Iconic 4 Chords)
> **I ➔ V ➔ VI ➔ IV**  
> *(Let It Be, Someone Like You, Despacito, etc.)*

### 🌌 Emotional / Cinematic Progression
> **VI ➔ IV ➔ I ➔ V**  
> *(Deep pop & rock ballads)*

### 🎷 Jazz / R&B Progression
> **II ➔ V ➔ I**  
> *(Sleek, sophisticated jazz turnaround)*

---

## 🛠️ Tech Stack

* **Framework:** [Flutter](https://flutter.dev) (Dart 3.x)
* **Audio Engine:** [flutter_soloud](https://pub.dev/packages/flutter_soloud) (C++ SoLoud Engine Bindings)
* **Typography:** [Google Fonts](https://pub.dev/packages/google_fonts) (Share Tech Mono)
* **Architecture:** Pure Reactive State & Custom Nashville Music Theory Math Engine.

---

## 💻 Getting Started & Installation

To run the project locally on your machine:

### Prerequisites
* Flutter SDK (3.19.0 or higher)
* Android Studio / Xcode (Emulator or Physical Device)

### Steps
```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/hichord_app.git

# Navigate to the project folder
cd hichord_app

# Install dependencies
flutter pub get

# Run static code analysis
flutter analyze

# Run the app
flutter run
```

---

## 🤝 Contributing

We welcome community contributions! Please read our [Contributing Guide](.github/CONTRIBUTING.md) to get started.

### 🗺️ Roadmap
- [ ] **MIDI Export (.mid):** Export looper recordings to standard MIDI files.
- [ ] **Custom SoundFont (SF2):** Load acoustic sampled soundbanks.
- [ ] **Tempo (BPM) Control:** Variable speed slider for drum loops.
- [ ] **WebAssembly Support:** Browser playback experience.

---

## 📜 License

This project is licensed under the [MIT License](LICENSE). Feel free to use, modify, and distribute as you wish.

---

<p align="center">
  Crafted with ❤️ for music lovers and open-source synth enthusiasts.
</p>
