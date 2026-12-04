# Pocket Heroes DTP (v2.0.5)

Nama app: Pocket Heroes DTP. Package: com.dtp.pheroes. Minimum Android 7.0 (API 24). Class internal tetap com.droidhang.* karena nama fungsi JNI di libgame.so terkait langsung dengan nama class tersebut.

[![Latest Release](https://img.shields.io/github/v/release/SiamAlSobari/pocket-heroes-android13-port?color=brightgreen&label=Release)](https://github.com/SiamAlSobari/pocket-heroes-android13-port/releases/latest)
[![Target SDK](https://img.shields.io/badge/targetSdkVersion-28-blue.svg)](https://developer.android.com)
[![Platform](https://img.shields.io/badge/Platform-Android%2011%20to%2015-orange.svg)](https://android.com)
[![Architecture](https://img.shields.io/badge/ABI-armeabi--v7a-lightgrey.svg)](https://developer.android.com/ndk/guides/abis)

A compatibility port and startup crash fix for Pocket Heroes v2.0.5 (`com.droidhang.ph`, released in 2014). This version installs and runs on Android 11 through 15 without force-closing.

---

## Downloads

- Latest release: [Pocket Heroes v2.0.5 Release 5 (v2.0.5-r5)](https://github.com/SiamAlSobari/pocket-heroes-android13-port/releases/tag/v2.0.5-r5)
- Direct APK: [pocket-heroes-dtp.apk](https://github.com/SiamAlSobari/pocket-heroes-android13-port/releases/download/v2.0.5-r5/pocket-heroes-dtp.apk)

---

## Android 14 and 15 Dialog

When launching the game on Android 14 or 15, the system shows this dialog:

> "This app is not compatible with the latest version of Android. Check for updates, or contact the app's developer."

This is Android's standard `DeprecatedAbiDialog`. It appears whenever a 32-bit binary (`armeabi-v7a`) runs on a 64-bit device. Tap "OK" to dismiss it; the game will continue to the title screen and run normally.

---

## Fixes Applied

The original 2014 APK crashes on modern Android devices due to removed APIs, missing runtime flags, and unhandled lifecycle events. The following changes fix those issues:

### FloatMath.ceil removal
Google removed `android.util.FloatMath` in Android 6.0 (API 23). The Cocos2d-x engine in `Cocos2dxBitmap` called `FloatMath.ceil(F)F` during text rendering, throwing a fatal `NoSuchMethodError` on launch. Calls now route through a helper method to `java.lang.Math.ceil(D)D`.

### OpenGL surface lifecycle guard
When Android 14 or 15 shows the compatibility dialog, the activity loses window focus and calls `onPause()`. In the original engine, this dispatched pause events to C++ before the OpenGL thread finished `nativeInit()`, causing a null pointer dereference (`SIGSEGV`) in `CCDirector`. A static `sNativeInitDone` flag in `Cocos2dxRenderer.smali` and `BEUtil.smali` now guards render, touch, pause, and resume events until native initialization completes.

### JNI class name preservation and signature bypass
Previous patches overwrote offset `0x006215B8` in `libgame.so` with a keystore MD5 string. That offset actually stores the class name `"com/wwcd/util/AndroidUtil"`, which broke JNI `FindClass` on startup. The clean binary is now extracted directly from the baseline APK, and signature verification is bypassed with `bx lr` opcodes in `verify` and `verifySignature` (`0x70 0x47`).

### Target SDK set to 28
Setting `targetSdkVersion` to 28 (Android 9) allows installation on Android 14 and 15 (which block targetSdk below 24). It also avoids Android 10+ Scoped Storage restrictions and Android 12+ requirements for `FLAG_IMMUTABLE` on `PendingIntent`, which the 2014 libraries do not set.

### Inactive SDKs and telemetry neutralized
- Patched Umeng analytics functions (`MobClickCpp`) with `bx lr` (`0x1e 0xff 0x2f 0xe1`) in `libgame.so`.
- Removed dead ad network initializations (Tapjoy, SponsorPay, InMobi, CrossPromotion) from `GameActivity.smali`.
- Added null checks in `DHGooglePaymentManager.smali` and `IOUtil.smali` to avoid crashes from missing directories and offline billing helpers.

### Unlimited food and stamina
The original game required 1 food point per stage, with a timer to regenerate points.
- Patched `DecreaseLife(int)` in `libgame.so` to return `true` without deducting food.
- Patched `UIStoryLayer::onLevel` to bypass food checks and skip the "Buy Food" popup.
- Restored `LifeMax` to the original 5 icons to prevent screen-edge overflow, while `BalanceLifeStatus` keeps stamina full without deducting chicken leg icons.

### Heroes cost crystals
Heroes are locked until hired, as in the original game. Every hero is bought with crystals (no real money, no free hire): `hero.xml` uses `unlockCost type="1"` for all roles (previously real-money heroes: role 14 = 100, role 20 = 180, role 26 (Aeron) = 260 crystals; other heroes keep their previous amounts). The hero code in `libgame.so` is unmodified.

---

## Bahasa Indonesia

Pilihan **Bahasa Indonesia** ditambahkan pada dialog pemilihan bahasa. Kamus lokal berada di `pocket-heroes-decompiled/assets/public/config/string/cn.xml` dan menggunakan slot bahasa internal yang sebelumnya tidak memiliki berkas kamus. Pilihan bahasa asli lainnya tetap tersedia.

Seluruh teks game yang tersimpan di kamus kini berbahasa Indonesia: label menu dan tombol, pengaturan, dialog akun dan notifikasi, tutorial, dialog cerita, deskripsi karakter, misi, pencapaian, nama lokasi, teks toko, **nama dan deskripsi semua skill (aktif, pasif, unggulan, perlengkapan, kartu), nama perlengkapan/senjata, nama kartu, dan tips taktik**. Pesan Android bawaan (Google Play, penagihan, Facebook) juga diterjemahkan.

Yang sengaja tidak diubah: nama diri (Eric, Camelot, Excalibur, dll.), kata serapan yang sudah lazim (Meteor, Shotgun, Veteran, Info, ID), dan slot cadangan "bucunzai" yang tidak dipakai game. Data terjemahan pertempuran ada di `tools/indonesian_full_locale.py`. Urutan penanda `%P`/`%D`/`%Ds` wajib dijaga karena game mengisinya berurutan.

Kamus terenkripsi dapat dibuat ulang setelah mengubah terjemahan dengan menjalankan:

```bash
python tools/add_indonesian_locale.py
```

Pemeriksaan statis lokalisasi dapat dijalankan dengan:

```bash
python -m unittest discover -s tests -p 'test_indonesian_locale.py'
```

### Perbaikan crash saat memilih Bahasa Indonesia (v2, Des 2026)

Gejala: begitu **Bahasa Indonesia** diketuk di dialog "Pilih Bahasa", game langsung keluar sendiri.

Penyebab: Bahasa Indonesia memakai slot bahasa native 1 (`cn`). Tiap slot punya 6 font bitmap sendiri (tabel di `libgame.so`), dan slot `cn` mencari `cn_cartoonist_45`, `cn_cartoonist_28`, `cn_angrybirds_26`, `cn_angrybirds_30`, `cn_angrybirds_30_story`, `cn_angrybirds_30_new`. Berkas itu tidak ada di `assets/public/font`. `ResourceManager::loadFontFile` membaca hasil `FNTConfigLoadFile` tanpa cek NULL, sehingga terjadi SIGSEGV.

Perbaikan: `python tools/patch_font_indonesia_v2.py` membuat keenam font `cn_*` sebagai salinan font Inggris (sama seperti baris font slot 0). Tidak ada perubahan pada `libgame.so`, smali, maupun `cn.xml`.

Keterbatasan yang masih ada: native menganggap slot 1 sebagai jalur "Mandarin" untuk gambar bertuliskan (logo "Pocket Heroes" di layar utama, tulisan menang/kalah, "Award", "Miss"/"Resist" di pertempuran). Gambar-gambar itu masih versi Mandarin; teks UI/cerita sudah Indonesia.

## Automated Tests

Run the test suite with pytest:

```bash
pytest tests/test_apk_compatibility.py
```

The tests verify:
- No `DT_TEXTREL` in native dynamic libraries.
- Exact patch bytes in `libgame.so` for signature bypass, telemetry, and stamina routines.
- Complete absence of `Landroid/util/FloatMath;` in decompiled Smali.
- Presence of lifecycle guards in `Cocos2dxRenderer.smali`.
- Valid v1, v2, and v3 APK signatures via `apksigner`.

---

## Building from Source

### Prerequisites
- JDK 17 or higher
- Python 3.10 or higher
- Android SDK build-tools (`zipalign` and `apksigner`)
- Apktool (`tools/apktool.jar`)

### Build Steps
1. Clone the repository:
   ```bash
   git clone https://github.com/SiamAlSobari/pocket-heroes-android13-port.git
   cd pocket-heroes-android13-port
   ```
2. Run the build script:
   ```bash
   python build_apk.py
   ```
3. The signed APK is written to `pocket-heroes-dtp.apk`.

**Catatan paket sumber ini:** arsip yang diterima tidak menyertakan `pocket-heroes-2-0-5.apk` dan `tools/apktool.jar`. Kedua berkas tersebut diperlukan oleh `build_apk.py`, jadi APK belum dapat dibangun dari paket ini sebelum keduanya disediakan.

---

## Repository Layout

```
├── pocket-heroes-decompiled/    # Decompiled Smali, assets, and AndroidManifest.xml
│   ├── AndroidManifest.xml     # Patched manifest (targetSdk 28, exported components)
│   ├── apktool.yml             # Apktool configuration
│   ├── lib/                    # Native libraries (armeabi, armeabi-v7a)
│   └── smali/                  # Patched Smali bytecode
├── tests/
│   ├── test_apk_compatibility.py # Automated compatibility tests
│   └── test_indonesian_locale.py # Indonesian locale validation
├── tools/                      # Keystore and build utilities
├── build_apk.py                # Build and patch script
└── README.md
```

---

## Disclaimer

This repository is maintained for preservation and compatibility research. Game assets, artwork, audio, and code remain the property of the original developer, Droidhang.

### Gift Code -> Supabase (kristal / koin / koin goblin)
Tombol Gift Code memanggil RPC `redeem_promo_code_device` di Supabase (lihat paket pocket-heroes-promo-admin). Hadiah ditambahkan lewat `BEUtil.addCoins` (coins) dan dua JNI kecil di `libgame.so`: `DHFacebook.nOnGetMyInfoSucceed(int)` = tambah crystal, `DHFacebook.nOnGetFriendsInfoSucceed(int)` = tambah coins goblin (memakai ulang callback Facebook yang tidak terpakai). Kode: `smali/com/droidhang/promo/PromoRedeemer.smali`, hook di `DHEditBox$1.smali`.

### Perbaikan Gift Code (Des 2026)
Hook promo sebelumnya hanya di `DHEditBox$1` yang tidak pernah dipanggil native, sehingga kode dikirim ke server Droidhang lama dan muncul "Network error". Sekarang hook ada di `Cocos2dxEditBoxDialog$2` (jalur dialog yang dipakai native): jika judul dialog memuat promo/gift/kode/code, input dikirim ke Supabase lewat `PromoRedeemer.interceptDialog`, bukan ke native.

## Gift Code (Supabase) - pesan hasil

Semua dialog input Gift Code (`showEditBox`, `showEditBox2`, dan IME "Done" pada `Cocos2dxEditBoxDialog`) dialihkan ke `PromoRedeemer`, yang memanggil RPC `redeem_promo_code_device` di Supabase. Server memilih pesan yang ditampilkan sebagai toast:

| Kondisi kode | Pesan di game | Kode (`code`) |
| --- | --- | --- |
| Ada dan valid | Berhasil! Crystal +X, Coins +Y, Coins Goblin +Z | REDEEMED |
| Tidak ada | Token tidak ditemukan. | CODE_NOT_FOUND |
| Sudah dihapus admin | Token sudah dihapus. | CODE_DELETED |
| Dinonaktifkan | Token dinonaktifkan. | CODE_INACTIVE |
| Lewat masa berlaku | Token sudah kedaluwarsa. | CODE_EXPIRED |
| Tidak ada internet | Tidak bisa terhubung ke server. Periksa internet lalu coba lagi. | - |

Jalankan `supabase_pocket_heroes_lengkap.sql` (satu file, tidak mereset data dan tidak mengubah login) di Supabase SQL Editor agar server memakai pesan di atas.
