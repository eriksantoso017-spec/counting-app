# Counter App - Flutter

Aplikasi counter yang dimigrasikan dari React Native ke Flutter untuk ukuran APK yang lebih kecil.

## Fitur

- Counter dengan dukungan angka besar (BigInt)
- Tombol Kurangi (kiri) dan Hitung (kanan) dengan bentuk pill
- Tombol Reset di tengah bawah
- Counter tidak bisa menjadi negatif (minimum 0)
- Penyimpanan lokal dengan SharedPreferences
- Haptic feedback
- Format angka dengan koma untuk readability

## Cara Menjalankan

1. Pastikan Flutter sudah terinstall
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Jalankan aplikasi:
   ```bash
   flutter run
   ```

## Build APK

Untuk build APK release:
```bash
flutter build apk --release
```

APK akan berada di `build/app/outputs/flutter-apk/app-release.apk`




