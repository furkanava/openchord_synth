# HiChord Mobile - Katkıda Bulunma Rehberi (Contributing Guide)

HiChord Mobile projesine katkıda bulunmak istediğiniz için teşekkür ederiz! 🎉
Bu proje açık kaynaklıdır ve topluluğun katkılarıyla büyümeyi hedefler.

## 🚀 Katkıda Bulunma Adımları

1. **Repoyu Fork'layın**
   Sağ üstteki `Fork` butonuna basarak projeyi kendi GitHub hesabınıza kopyalayın.

2. **Branch Oluşturun**
   Anlamlı bir branch ismi ile yeni bir dal oluşturun:
   ```bash
   git checkout -b feature/harika-yeni-ozellik
   # veya
   git checkout -b fix/ses-cizirtisi-hatasi
   ```

3. **Geliştirmenizi Yapın**
   - Kod standartlarına özen gösterin.
   - Değişikliklerinizi yapmadan önce `flutter analyze` komutunu çalıştırarak hata olmadığından emin olun:
     ```bash
     flutter analyze
     ```

4. **Commit ve Push Yapın**
   Commit mesajlarınızı anlaşılır yazın (Örn: `feat: Arpeggiator hiz kontrolu eklendi` veya `fix: Looper zamanlama hatasi duzeltildi`).
   ```bash
   git add .
   git commit -m "feat: Yeni synthesizer ses preseti eklendi"
   git push origin feature/harika-yeni-ozellik
   ```

5. **Pull Request (PR) Açın**
   Kendi reponuzdan ana depoya bir Pull Request gönderin. PR şablonundaki soruları yanıtlayın.

---

## 🛠️ Gelecek Yol Haritası & Katkı Beklenen Alanlar (Roadmap)
- [ ] **MIDI Export (.mid):** Çalınan akor döngülerini MIDI dosyası olarak dışa aktarma.
- [ ] **SoundFont / SF2 Desteği:** Gerçek akustik piyano/gitar sesleri yükleyebilme.
- [ ] **Ekstrem Efektler:** Delay, Chorus, Tremolo, Flanger arayüz kontrolleri.
- [ ] **Metronom & Tempo Ayarı:** Ritimler için özelleştirilebilir BPM slider'ı.

Sorularınız için [Issues](../../issues) bölümünden başlık açabilirsiniz!
