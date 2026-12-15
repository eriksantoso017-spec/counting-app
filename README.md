# Counter App

Aplikasi penghitung (*counter*) dengan dukungan angka tak terbatas (`BigInt` / `BigInteger`), tema gelap minimalis, umpan balik haptik, dan penyimpanan lokal persisten. Repositori ini mencakup beberapa implementasi klien (Kotlin Native Android, Flutter, dan React Native / Expo) beserta layanan backend FastAPI.

## Struktur Proyek

```text
app-counter-main/
├── kotlin_app/     # Aplikasi Android native (Kotlin + Gradle)
├── flutter_app/    # Aplikasi lintas platform (Flutter / Dart)
├── frontend/       # Aplikasi React Native / Expo (TypeScript)
├── backend/        # API server FastAPI + MongoDB (Motor)
└── tests/          # Direktori pengujian backend
```

## Fitur Utama

- Dukungan angka besar tanpa batas presisi (`BigInteger` / `BigInt`) dengan pemisah ribuan
- Tombol **Hitung**, **Kurangi**, dan **Reset** dengan *haptic feedback*
- Penyimpanan nilai counter secara lokal (`SharedPreferences` / `AsyncStorage`)
- Tampilan gelap (*dark mode*) dengan tipografi kustom `OneUI6`

## Cara Menjalankan

### 1. Kotlin Native (`kotlin_app`)
1. Buka folder `kotlin_app/` di Android Studio (file `local.properties` akan dibuat otomatis oleh Android Studio).
2. Lakukan **Sync Gradle** lalu jalankan di emulator/perangkat, atau build lewat terminal:
   ```bash
   cd kotlin_app
   ./gradlew assembleDebug
   ```

### 2. Flutter (`flutter_app`)
```bash
cd flutter_app
flutter pub get
flutter run
```

### 3. React Native / Expo (`frontend`)
```bash
cd frontend
yarn install
yarn start
```

### 4. Backend FastAPI (`backend`)
1. Salin file contoh environment dan sesuaikan kredensial MongoDB Anda:
   ```bash
   cd backend
   cp .env.example .env
   ```
2. Install dependensi dan jalankan server:
   ```bash
   pip install -r requirements.txt
   uvicorn server:app --reload
   ```

## Catatan Keamanan

File yang mengandung informasi lokal atau rahasia sudah diblokir melalui `.gitignore` dan **tidak boleh** di-commit ke GitHub:
- `.env` dan semua variannya (hanya commit `.env.example`)
- `local.properties` (berisi path Android SDK lokal)
- File keystore/signing (`*.jks`, `*.keystore`, `key.properties`, `*.pem`, `*.key`)
- Hasil build dan cache (`build/`, `.gradle/`, `node_modules/`, `.metro-cache/`, `*.apk`, `*.aab`)
