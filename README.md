# 🎹 HiChord Mobile - Pocket Synthesizer & Chord Workstation

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen.svg?style=for-the-badge)](.github/CONTRIBUTING.md)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20macOS-blue?style=for-the-badge)](https://flutter.dev)

> **"Herhangi bir akoru anında çalın. Hiçbir müzik teorisi bilmeden."**  
> HiChord Mobile, popüler fiziksel donanım synth cihazı **HiChord**'un Flutter ile geliştirilmiş, açık kaynaklı ve tam teşekküllü mobil dijital uyarlamasıdır.

---

## 📸 Arayüz & Görsel Tasarım (UI Overview)

Uygulama, gerçek donanım cihazının estetiğine ve ergonomisine sadık kalınarak skeuomorphic (fiziksel nesne simülasyonu) yaklaşımla tasarlanmıştır:

```
+-----------------------------------------------------------------------------------------+
|                                    HICHORD MOBILE                                       |
| +-------------------------------------------------------------------------------------+ |
| | [ ::: Hoparlör ::: ]   | OLED EKRAN: READY / Key: C | Oct: 4   | [REC] [LAYERS] [CLEAR]| |
| |                        | Wav: SIN | Inv: Root | Trk: 1         | [BEAT] [KIT] [REVERB] | |
| | [Vol]  [===========]   |                                       -----------------------| |
| | [Filt] [===========]   |                                       [KEY] [OCT] [PRESET][MODE]| |
| |                        |                                                              | |
| |    ( 🕹️ Joystick )     |   [  I  ]     [  II  ]    [  III ]    [  IV ]               | |
| |    8-Yönlü Modifikatör |   CMaj        DMin        EMin        FMaj                  | |
| |                        |                                                              | |
| |                        |               [  V  ]     [  VI  ]    [ VII  ]               | |
| |                        |               GMaj        AMin        BDim                   | |
| +-------------------------------------------------------------------------------------+ |
+-----------------------------------------------------------------------------------------+
```

* **Yatay (Landscape) Ergonomi:** Fiziksel donanımı iki elle tutarak çalma hissi.
* **Alüminyum Gövde & OLED Ekran:** Stüdyo tipi dijital bilgi ekranı ve dokunsal 3D pad'ler.

---

## 🔥 Temel Özellikler (Key Features)

### 🎼 1. Nashville Number System & 84,000+ Akor Kombinasyonu
* **7 Derece Pad'i (I - VII):** Seçilen ana tona (Key) göre uyumlu akorlar otomatik hesaplanır. Detone olma riski yoktur.
* **Tüm Tonlar ve Oktavlar:** 12 Müzik Tonu (C, C#, D, D#...) ve 5 Oktav aralığı.
* **Çevrimler (Inversions):** Root, 1st Inversion, 2nd Inversion seçenekleri.

### 🕹️ 2. 8-Yönlü Dinamik Joystick Modifikatörü
Akor pedine basarken sol elle joystick hareket ettirilerek akor karakteri real-time değiştirilir:
* ⬆️ **Yukarı:** Major 7th (Maj7) / Parıldayan sesler
* ⬇️ **Aşağı:** Suspended (Sus4) / Askıda kalan sinematik sesler
* ⬅️ **Sola:** Dominant 7th (7) / Blues & Funk
* ➡️ **Sağa:** Minor (Min) / Hüzünlü tınlayan akorlar
* ↖️ ↗️ ↙️ ↘️ **Çaprazlar:** Diminished, Augmented, Sus2 vb.

### 🎹 3. 10 Profesyonel Synthesizer Preseti
C++ tabanlı **SoLoud** ses motoru üzerinde sentezlenen özel presetler:
1. **Pure Sine:** Yumuşak ve saf synth.
2. **Retro 8-Bit:** Chiptune oyun tonları.
3. **SuperSaw Lead:** Zengin ve geniş lead tonu.
4. **Dreamy Pad:** Sinematik ortam sesi.
5. **Harsh Bass:** Derin ve sert baslar.
6. **Fat Square:** Dolgun vintage square wave.
7. **Glassy Bell:** Kristal berraklığında kristal tonlar.
8. **Chiptune Pluck:** Hızlı ve dinamik plucklar.
9. **Cinematic Brass:** Görkemli pirinç enstrüman hissi.
10. **Lofi Keys:** Sıcak ve retro anahtarlar.

### 🎛️ 4. 13 Çalma Modu (Arpeggiator & Strum)
* **CHORD Modu:** Klasik blok akor çalımı.
* **ARPEGGIATOR Modu:** Akor notalarını sırayla ritmik olarak çalar (*Stranger Things* synthwave tarzı).
* **STRUM Modu:** Gitar teline vurur gibi notaları 50ms gecikmeyle arka arkaya çalar.

### 🥁 5. 4 Ritim Kiti (Drum Machine)
Dahili sentezlenmiş gapless (kesintisiz) davul loop'ları:
* 🎵 **POP (120 BPM):** Klasik 4/4 pop ritmi.
* ☕ **LO-FI (85 BPM):** Sakin, vinil efektli arka plan ritmi.
* 🎧 **HIPHOP (95 BPM):** Boom-bap tarzı ritim altyapısı.
* ⚡ **SYNTHWAVE (110 BPM):** Enerjik 80'ler kulüp ritmi.

### 🎚️ 6. 4-Kanallı Multi-Track Looper
* **Katman Katman Kayıt:** Akor dizilimlerini (Track 1), üzerine arpej melodilerini (Track 2, 3, 4) kaydetme ve oynatma.
* **Bağımsız Kanal Temizleme:** İstediğin katmanı tek tuşla silip yeniden kaydetme.

### 🌊 7. Stüdyo Efektleri & DSP Filtreler
* **Freeverb Reverb:** Devasa salon yankısı stüdyo efekti.
* **Low-Pass Filter Slider:** Sesin parlaklığını veya boğukluğunu real-time ayarlama (Biquad Resonant Filter).
* **ADSR Release Envelope:** Tuş bırakıldığında sesin yumuşakça sönümlenmesi (400ms fade-out).

---

## 📖 Hızlı Başlangıç & Şarkı Formülleri (How to Play)

HiChord Mobile ile dünyadaki popüler şarkıların %80'ini 2 dakikada çalabilirsiniz!

### 🎸 Pop Şarkı Formülü (Efsanevi 4 Akor)
> **I ➔ V ➔ VI ➔ IV**  
> *(Let It Be, Someone Like You, Despacito vb.)*

### 🌌 Hüzünlü / Sinematik Formül
> **VI ➔ IV ➔ I ➔ V**  
> *(Duygusal pop ve rock ballad'ları)*

### 🎷 Jazz / R&B Havası
> **II ➔ V ➔ I**  
> *(Havalı ve şık caz geçişleri)*

---

## 🛠️ Teknolojik Mimari (Tech Stack)

* **Framework:** [Flutter](https://flutter.dev) (Dart 3.x)
* **Audio Engine:** [flutter_soloud](https://pub.dev/packages/flutter_soloud) (C++ SoLoud Audio Engine Bindings)
* **Typography:** [Google Fonts](https://pub.dev/packages/google_fonts) (Share Tech Mono)
* **State & Logic:** Pure Reactive State Management & Custom Math Engine for Nashville Notation.

---

## 💻 Kurulum & Çalıştırma (Getting Started)

Projeyi kendi bilgisayarınızda çalıştırmak için:

### Gereksinimler
* Flutter SDK (3.19.0 veya üzeri)
* Android Studio / Xcode (Emulator veya Fiziksel Cihaz)

### Adımlar
```bash
# Repoyu klonlayın
git clone https://github.com/KULLANICI_ADI/hichord_app.git

# Proje dizinine girin
cd hichord_app

# Bağımlılıkları yükleyin
flutter pub get

# Analyzer kontrolü yapın
flutter analyze

# Uygulamayı çalıştırın
flutter run
```

---

## 🤝 Katkıda Bulunma (Contributing)

Topluluk katkılarına tamamen açığız! Katkıda bulunmak için lütfen [Katkıda Bulunma Rehberi](.github/CONTRIBUTING.md)'ni okuyun.

### Yol Haritası (Roadmap / Gelecek Özellikler)
- [ ] **MIDI Export (.mid):** Kaydedilen döngüleri MIDI olarak dışa aktarma.
- [ ] **Custom SoundFont (SF2):** Harici enstrüman dosyası yükleme.
- [ ] **Tempo (BPM) Kontrolü:** Davul ritimlerinin hızını ayarlama.
- [ ] **Web Desteği:** WebAssembly tabanlı ses deneyimi.

---

## 📜 Lisans (License)

Bu proje [MIT Lisansı](LICENSE) altında lisanslanmıştır. Dilediğiniz gibi kullanabilir, özelleştirebilir ve dağıtabilirsiniz.

---

<p align="center">
  Crafted with ❤️ for music lovers and open-source enthusiasts.
</p>
