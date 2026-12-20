<p align="center"><img src="docs/icon.png" width="128" height="128" alt="HexShot icon"></p>

<h1 align="center">HexShot</h1>

<p align="center">A local <b>screenshot and annotation</b> tool for macOS that never sends anything to the internet. Select an area, draw on it, then copy it to the clipboard or save it.</p>

<p align="center"><a href="https://github.com/Huseyinkayaw/HexShot/raw/main/release/HexShot.dmg"><b>⬇ Download HexShot.dmg</b></a> &nbsp;·&nbsp; macOS 14+ &nbsp;·&nbsp; Apple Silicon &nbsp;·&nbsp; Free &amp; open source &nbsp;·&nbsp; <a href="#türkçe">Türkçe</a></p>

![HexShot](docs/screenshot.png)

## How to install & open
Requires macOS 14+ on an Apple Silicon Mac (M1 or later).

1. **[⬇ Download HexShot.dmg](https://github.com/Huseyinkayaw/HexShot/raw/main/release/HexShot.dmg)**
2. Open the DMG and drag **HexShot** into the **Applications** folder.
3. Open HexShot. Because the app is free and not notarized by Apple, macOS shows *"HexShot" Not Opened — Apple could not verify…*. Click **Done**.
4. Open **System Settings → Privacy & Security**, scroll down to *"HexShot" was blocked…* and click **Open Anyway**, then enter your Mac password. You only need to do this once.
5. When asked, allow **Screen Recording** in System Settings → Privacy & Security.

Prefer Terminal? Steps 3–4 can be replaced with:

```bash
xattr -dr com.apple.quarantine /Applications/HexShot.app
```

SHA-256 of the DMG: `90ee84181e8d98926a57f5d454ae281650355cadf5f52ac8780bee7b0367aac3`

Updates are signed with the same identity, so the permissions you granted stay in place after updating.

## Features
- Region and full-screen capture (shortcuts assignable in Settings)
- Tools: pen, line, arrow, rectangle, ellipse, highlighter, text, blur (pixelate), numbered steps
- Single-key tool switching (`V P L A R E M T B` …), colors, stroke sizes, undo
- Copy with `⌘C` / `Enter` / double-click, save with `⌘S`
- Lives in the menu bar, optional launch at login

## Lightweight
- Memory: about 15 MB in the background.
- While capturing it holds a full-resolution image of each screen (about 100 MB on two screens) and releases it when you finish.
- CPU while idle: 0% — it waits for the keyboard shortcut. Writes to disk only when you save.

Measured on an Apple Silicon Mac with macOS’s own per-process counters (the “Memory” column in Activity Monitor).

## Privacy & security
- Makes no network connections.
- Screenshots go only to the clipboard or to a file you choose; nothing is written anywhere else.
- Blur permanently destroys the pixels underneath (not a reversible filter).

## Build from source
Requirements: macOS 14+, Apple Silicon, Xcode Command Line Tools.

```bash
./build.sh               # build and install to /Applications
./build.sh --no-install  # build only
./release.sh             # build, verify the signature, create release/HexShot.dmg
```

## More Hex apps
[HexDock](https://github.com/Huseyinkayaw/HexDock) · [HexNote](https://github.com/Huseyinkayaw/HexNote) · [HexClipboard](https://github.com/Huseyinkayaw/HexClipboard) · [HexCam](https://github.com/Huseyinkayaw/HexCam) · [HexFont](https://github.com/Huseyinkayaw/HexFont)

---

## Türkçe

<p align="center">macOS için yerel, internete hiçbir şey göndermeyen <b>ekran görüntüsü ve işaretleme</b> aracı. Alan seçin, üzerine çizin, panoya kopyalayın ya da kaydedin.</p>

<p align="center"><a href="https://github.com/Huseyinkayaw/HexShot/raw/main/release/HexShot.dmg"><b>⬇ HexShot.dmg dosyasını indirin</b></a> &nbsp;·&nbsp; macOS 14+ &nbsp;·&nbsp; Apple Silicon &nbsp;·&nbsp; Ücretsiz ve açık kaynak</p>

**Kurulum ve ilk açılış** (macOS 14+, Apple Silicon / M1 ve üstü)

1. **[⬇ HexShot.dmg dosyasını indirin](https://github.com/Huseyinkayaw/HexShot/raw/main/release/HexShot.dmg)**
2. DMG'yi açın ve **HexShot**'u **Uygulamalar** klasörüne sürükleyin.
3. HexShot'u açın. Uygulama ücretsiz olduğu ve Apple tarafından onaylanmadığı için macOS *"HexShot" Açılmadı — Apple … doğrulayamadı* uyarısı gösterir. **Bitti**'ye basın.
4. **Sistem Ayarları → Gizlilik ve Güvenlik**'i açın, aşağı inip *"HexShot" engellendi* satırındaki **Yine de Aç**'a tıklayın ve Mac şifrenizi girin. Bu yalnızca bir kez yapılır.
5. İstendiğinde Sistem Ayarları → Gizlilik ve Güvenlik'ten **Ekran Kaydı** izni verin.

Terminal kullanıyorsanız 3–4. adımların yerine: `xattr -dr com.apple.quarantine /Applications/HexShot.app`

DMG SHA-256: `90ee84181e8d98926a57f5d454ae281650355cadf5f52ac8780bee7b0367aac3`

Güncellemeler aynı imzayla yayınlanır: verdiğiniz izinler güncellemeden sonra da korunur.

**Özellikler**
- Alan seçme ve tam ekran yakalama (kısayollar ayarlardan atanır)
- Araçlar: kalem, çizgi, ok, dikdörtgen, elips, fosforlu kalem, metin, bulanıklaştırma (pikselleştirme), numaralı adım
- Tek tuşla araç seçimi (`V P L A R E M T B` …), renkler, kalınlıklar, geri alma
- `⌘C` / `Enter` / çift tık ile panoya kopyala, `⌘S` ile kaydet
- Menü çubuğunda çalışır, girişte başlatılabilir

**Hafiflik**
- Bellek: arka planda yaklaşık 15 MB.
- Çekim sırasında her ekranın tam çözünürlüklü görüntüsünü tutar (iki ekranda yaklaşık 100 MB); bitirince bırakır.
- Boştayken işlemci: %0 — klavye kısayolunu bekler. Diske yalnızca kaydettiğinizde yazar.

Apple Silicon bir Mac'te macOS'un işlem başına sayaçlarıyla ölçülmüştür (Etkinlik Monitörü'ndeki “Bellek” sütunu).

**Gizlilik ve güvenlik**
- İnternete bağlanmaz.
- Görüntü yalnızca panoya veya seçtiğiniz dosyaya gider.
- Bulanıklaştırma alttaki pikselleri kalıcı olarak yok eder (geri döndürülemez).

**Kaynaktan derleme:** macOS 14+, Apple Silicon ve Xcode Command Line Tools gerekir. `./build.sh` derler ve `/Applications`'a kurar; `./build.sh --no-install` yalnızca derler; `./release.sh` imzayı doğrular ve `release/HexShot.dmg` kurulum dosyasını üretir.

**Diğer Hex uygulamaları:** [HexDock](https://github.com/Huseyinkayaw/HexDock) · [HexNote](https://github.com/Huseyinkayaw/HexNote) · [HexClipboard](https://github.com/Huseyinkayaw/HexClipboard) · [HexCam](https://github.com/Huseyinkayaw/HexCam) · [HexFont](https://github.com/Huseyinkayaw/HexFont)
