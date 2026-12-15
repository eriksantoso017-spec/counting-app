# Counter App - Kotlin Native

Aplikasi counter yang dimigrasikan ke Kotlin native Android untuk ukuran APK yang lebih kecil.

## Keuntungan Kotlin Native

- **Ukuran APK lebih kecil** - Tidak ada runtime tambahan seperti Flutter
- **Performa native** - Kompilasi langsung ke bytecode Android
- **Integrasi lebih baik** - Akses langsung ke semua API Android

## Fitur

- Counter dengan dukungan angka besar (BigInteger)
- Tombol Kurangi (kiri) dan Hitung (kanan) dengan bentuk pill
- Tombol Reset di tengah bawah
- Counter tidak bisa menjadi negatif (minimum 0)
- Penyimpanan lokal dengan SharedPreferences
- Haptic feedback
- Format angka dengan koma untuk readability

## Cara Build

1. Pastikan Android Studio sudah terinstall
2. Buka project di Android Studio
3. Sync Gradle files
4. Build APK:
   - **Debug**: Build > Build Bundle(s) / APK(s) > Build APK(s)
   - **Release**: Build > Generate Signed Bundle / APK > APK

Atau menggunakan command line:
```bash
./gradlew assembleRelease
```

APK release akan berada di `app/build/outputs/apk/release/app-release.apk`

## Ukuran APK

Dengan optimasi ProGuard dan shrinkResources, ukuran APK akan lebih kecil dibandingkan Flutter.




