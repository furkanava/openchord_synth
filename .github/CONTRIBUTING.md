# OpenChord Workstation - Contributing Guide

Thank you for your interest in contributing to OpenChord Workstation! 🎉
This project is open-source, and we welcome contributions from developers, musicians, and designers around the world.

---

## 🚀 How to Contribute

1. **Fork the Repository**
   Click the `Fork` button at the top right of this repository to create your own copy.

2. **Create a Feature Branch**
   Create a descriptive branch for your work:
   ```bash
   git checkout -b feature/awesome-new-synth-preset
   # or
   git checkout -b fix/looper-timing-sync
   ```

3. **Make Your Changes**
   - Follow Flutter & Dart clean code practices.
   - Run `flutter analyze` before committing to ensure there are no static errors or warnings:
     ```bash
     flutter analyze
     ```

4. **Commit & Push**
   Write clear and descriptive commit messages:
   ```bash
   git add .
   git commit -m "feat: Add new lo-fi synth preset and reverb parameter"
   git push origin feature/awesome-new-synth-preset
   ```

5. **Open a Pull Request (PR)**
   Submit a Pull Request from your fork to our `main` branch. Complete the PR template checklist.

---

## 🛠️ Roadmap & Contribution Wishlist
- [ ] **MIDI File Export (.mid):** Export recorded looper tracks to standard MIDI files.
- [ ] **Audio Source Pooling:** Optimized voice pool for zero-latency note triggering.
- [ ] **BPM / Metronome Slider:** Adjustable tempo control for drum machine beats.
- [ ] **SoundFont / SF2 Integration:** Support for sampled acoustic instruments.

If you have questions, feel free to open a thread under [Issues](../../issues)!
