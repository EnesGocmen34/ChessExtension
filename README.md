# ♟️ Türkçe Satranç Koçu — Lichess & Chess.com Chrome Eklentisi (Stockfish 19)

**Lichess.org** ve **Chess.com** üzerinde canlı Türkçe satranç koçluğu sunan, gömülü **Stockfish 19 WASM** ve tek tıkla aktif edilebilen çok çekirdekli **Native Stockfish 19 (`.exe`)** destekli Chrome eklentisi.

- 🌐 Web Sitesi: [enesgocmen.onrender.com](https://enesgocmen.onrender.com)
- 💻 GitHub: [github.com/EnesGocmen34](https://github.com/EnesGocmen34)

---

## 🚀 15 Saniyede Kurulum (Sıfır Ayar, Sıfır Python)

### Adım 1 — Eklentiyi Chrome'a Yükle (Zorunlu)
1. Sağ üstteki **Code → Download ZIP** butonuna tıkla ve arşivi bir klasöre çıkar.
2. Chrome'da adres çubuğuna **`chrome://extensions`** yaz ve sağ üstten **Geliştirici Modu (Developer Mode)** anahtarını aç.
3. **Paketlenmemiş öğe yükle (Load unpacked)** butonuna tıkla ve çıkardığın klasörün içindeki **`chrome_extension`** klasörünü seç.
4. Eklenti bu andan itibaren gömülü **Stockfish 19 WASM** ile ek hiçbir işlem yapmadan anında çalışır!

### Adım 2 — Turbo Hız: Native Stockfish 19 (`.exe`) Kurulumu (Opsiyonel — 1 Tık)
Tarayıcı içi WASM yerine bilgisayarındaki çok çekirdekli **`stockfish.exe`** ile 5–15 kat daha hızlı analiz için:
1. Ana klasördeki **`KURULUM_NATIVE_SF19.bat`** dosyasına **1 kez çift tıkla**.
   - ID sormaz, Python istemez, yönetici izni gerekmez.
   - `sf19_native_host.exe` ve `stockfish.exe` dosyalarını otomatik olarak `%LOCALAPPDATA%\EngoChessSF19\` klasörüne kopyalayıp Chrome/Edge/Brave kaydını yapar.
   - İndirdiğin ZIP klasörünü sonradan taşırsan veya silsen bile Native SF19 bozulmaz.
2. Bir daha hiçbir `.bat` veya siyah konsol penceresi açmana gerek yok — Chrome arka planda `stockfish.exe`'yi kendisi sessizce başlatır ve kapatır.

> Kaldırmak istersen `KALDIR_NATIVE_SF19.bat` dosyasına çift tıklaman yeterli.

---

## ✨ Özellikler

- **Lichess.org & Chess.com Tam Destek:** Canlı tahta okuma, hamle kalitesi sınıflandırması (Mükemmel / İyi / Hafif Hata / Hata / Blunder) ve maç içi doğruluk yüzdesi (`%`).
- **Hibrit Motor (Native `.exe` → WASM):** Tek tıkla `Oto`, `Yerel Native SF19 (.exe)` veya `Tarayıcı İçi WASM` seçimi.
- **Ayarlanabilir Düşünme Süresi (`50–10000 ms`):** `⚡ 150ms`, `🔥 400ms`, `⚖️ 1000ms`, `🧠 2500ms` hızlı profilleri ile süre sıkışmasında anında yanıt.
- **Sadece Eval Barı Modu (İpucu Gizle):** Önerileri, okları, derinliği ve geri bildirimleri gizleyip yalnızca değerlendirme barını gösterir.
- **Sabit & Ölçeklenebilir Modern Panel:** Bildirimlerle zıplamayan sağ-alt sabit çerçeve ve `%70 – %135` canlı boyut ayarı.
- **Türkçe Sesli Komut & Bilgisayara Karşı Oto Oynama (Chess.com):** Opsiyonel `Min–Max` bekleme aralığı ve doğal Türkçe sesli hamle desteği.

---
Made by **[Enes GÖÇMEN](https://enesgocmen.onrender.com)** • [GitHub](https://github.com/EnesGocmen34)
